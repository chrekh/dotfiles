;;; ...  -*- lexical-binding: t -*-

;; Exchange bindings for "RETURN" and "LINEFEED" to support indentation.
(define-key global-map "\C-j" 'newline)
(define-key global-map "\C-m" 'reindent-then-newline-and-indent)

(define-key global-map "\C-x\C-o" 'bury-buffer)
(define-key global-map "\C-m" 'newline-and-indent)
(define-key global-map "\C-d" 'delete-char-or-list)
(define-key global-map "\C-u" 'kill-whole-line) ; like kill-whole-line in ~/.inputrc
(define-key global-map "\C-z" 'universal-argument) ; C-u is kill-whole-line
(define-key universal-argument-map "\C-z" 'universal-argument-more)
(define-key global-map "\C-cw" 'append-signature-long)
(define-key global-map "\C-c\C-w" 'append-signature-short)
(define-key global-map "\M-g" 'goto-line)
(define-key global-map "\C-ci" 'isearch-toggle-case-fold)

(define-key text-mode-map "\e\t" 'lisp-complete-symbol)

(cond ((fboundp 'magit-status)
       (define-key global-map "\C-xvf" 'magit-status)))
(cond ((>= emacs-major-version 21)
       (define-key global-map [home] 'beginning-of-buffer)
       (define-key global-map [end] 'end-of-buffer)
       ))
