package main

import (
	"fmt"
	"os"
	"os/user"
	"interpretingo/repl"
)

func main() {
	user, err := user.Current()
	if err != nil {
		panic(err)
	}

	fmt.Printf("Welcome to `interpretingo`, %s!\n", user.Username)
	repl.Start(os.Stdin, os.Stdout)
}
