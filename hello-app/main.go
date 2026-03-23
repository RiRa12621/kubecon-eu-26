package main

import (
	"flag"
	"fmt"
	"io"
	"net/http"

	"go.uber.org/zap"
)

// main collects input flags, initalizes the logger and starts the http listener
func main() {
	// input flags
	portPtr := flag.String("port", "8080", "listen port")
	interfacePtr := flag.String("interface", "0.0.0.0", "listen interface")

	flag.Parse()

	// logger init
	logger, _ := zap.NewProduction()
	defer logger.Sync()

	logger.Info("starting http listener")
	http.HandleFunc("/", helloHandler)
	err := http.ListenAndServe(*interfacePtr+":"+*portPtr, nil)
	if err != nil {
		logger.Error("can't start http listener",
			zap.Error(err))
	}

}

// helloHandler accepts GET requests and returns "Hello there"
func helloHandler(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	_, err := io.WriteString(w, fmt.Sprint("Hello there"))
	if err != nil {
		w.WriteHeader(http.StatusInternalServerError)
		return
	}
	return
}
