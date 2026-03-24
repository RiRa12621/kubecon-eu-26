package main

import (
	"encoding/json"
	"flag"
	"net/http"
	"os"

	"go.uber.org/zap"
)

type Response struct {
	Message  string `json:"message"`
	Hostname string `json:"hostname"`
	Stage    string `json:"stage"`
	Version  string `json:"version"`
}

func main() {
	port := flag.String("port", "8080", "listen port")
	listenInterface := flag.String("interface", "0.0.0.0", "listen interface")
	stage := flag.String("stage", "unknown", "tutorial stage")
	version := flag.String("version", "v0.1.0", "app version")
	flag.Parse()

	logger, err := zap.NewProduction()
	if err != nil {
		panic("failed to initialize logger: " + err.Error())
	}
	defer logger.Sync()

	hostname, err := os.Hostname()
	if err != nil {
		logger.Warn("could not get hostname",
			zap.Error(err))
		hostname = "unknown"
	}

	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		if r.Method != http.MethodGet {
			w.WriteHeader(http.StatusMethodNotAllowed)
			return
		}

		resp := Response{
			Message:  "Hello from the 5 Stages of Kubernetes!",
			Hostname: hostname,
			Stage:    *stage,
			Version:  *version,
		}

		w.Header().Set("Content-Type", "application/json")
		json.NewEncoder(w).Encode(resp)
	})

	addr := *listenInterface + ":" + *port
	logger.Info("starting http listener",
		zap.String("addr", addr),
		zap.String("stage", *stage),
		zap.String("version", *version))

	if err := http.ListenAndServe(addr, nil); err != nil {
		logger.Fatal("can't start http listener",
			zap.Error(err))
	}
}
