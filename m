Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606067;
	b=V7s6047/af7kD8C/zob4NZdbi4nHZyZPDok+l/EhevYEQpczNfhC2KH8wYd3NrkFbWd+
	 g59SLnpNab0VlYLuhTgPRlKhfTK8Sori6Wu56Xnwcd0XwgwgLR9l6hGheJRtkt9V9BFev
	 GNf17zeVFz9wrxWE3/47e/jW0NmilG6PAdXaS/StnwpXcWo8XrnHM8yusBNRBqng0JXYz
	 DtgFjbad9UBMtOVMiyrCWFLCo9bW//iTKLHAnfYlwLb+s/NbeV8huRRKbJ6j9WQvDq8xg
	 bloRvRwrcmv8EQEsIFsROqIgLdihDt+OCEk8vf0y4QkJrb8FUUiaLO8j6usL+7e4QEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
	b=49AxHFKou3LFzLJ9LfUkm5aVmtRd7FFvuvcwoFUbJGqCcqGIkc6+NB0QlgU+b3N84n7K
	 jLL0osocX+p4s61fnxNMir6ZF928rzim66ihq31XWvXsHdliZ2Al+3g9Zg5YqBrCHuKBb
	 1OWxUz3M4qiglZKgPHUr2QtZD2zEosVGKyanKy4Os7cLGy1w4vJ5eaBLtexfQpZjmtUcl
	 ROiFYU9oSg697ittklbXi7O35AxxtbKlienXMZRY7vZeIW1BCimUKgCSbmsgnLs9PQOf1
	 GTPztLrP5fbat1KL2ZCDIYZIuuq2CoTAQGg9+zUTeJscV1FJR+NxSRI0OkhsEigACPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="QuBUKe/e";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEC9606A684
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 01:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEC9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QuBUKe/e
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3866a784546so3910760eec.0
        for <linux-crypto@vger.kernel.org>; Sun, 06 Dec 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796606066; x=1797210866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=QuBUKe/eXrTIEL472se0+2cMsTawVl7QwWVb55VUBPONvlJ7CX1HBYFsWQ+AIh3hf4
         J6z+qtK/e1WV/8ATkpE7GRAFyfrqMC24OtlLep5iqiXNKbrcHBCmrPc5E1ByOnwz4KG2
         9ylC7iThCOcN2157tzXGLtAQSnmvy/1oUUXXY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606066; x=1797210866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=W54kLnsU0u18giOMlLSBPDPOXapKfwxk40qhbQQeAnoUf5XON23uIUq0O8hrL98WfZ
         aad4n3Q03ez+rVqAWNDZNVUH9xz9hoRHf4qBRpwHtwigkS+7mHOZkso+lc0byoI8IIAZ
         OTYRbgmTpFJIg/ymBJ3Nk7o3xFs3iL1ijgxAUK8tSBcdic/ivTtxQrWtPtYkDD20SQWa
         eC6WuQvdivUtnYiuOa/Fj6HeA6eYwVX5mT3yLY9trWBuCHFp75tPUoHNALu3ClIzKOHa
         5SkaMGKeNTVeOsBQHauPMgAp3eqBGYVXQQpoHu0wJDU0TaOv63ChMvjxpCesLNnD1hpX
         xNrw==
X-Forwarded-Encrypted: i=1; AL+hErFEkoZ6sLW0+uUBqwErIMshsYm6m8cFNdYiX5BsHJwhz9b/dG6XIMQaKHpcXjZn1rR1sQNUiPDErofA0kA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmsSDBg1/GtPQaSorfjU0qrWMwVLFrs6kDcRc6sgdAO1HgQwpL
	swyqqHtQPOq81hAdI3byIrLah5sHo/L2P365ncfsCY6yKWzPU31EqkuYuwHbsfETnQ==
X-Gm-Gg: AZFdTZccTXICCwTJALsVb2HSDDRVOdNyBqq+m/zCq9it1nGkkgI9J1Bl0FukUkgjCso
	tedRi4jeJ4xewJ7/k41tWQR6ClvRzcfjNdyioGHXfGmqWSY+nwR1pbiVs+xQXqJdInsifQNLejf
	5ptEd59XV9F+KiOJRaeBliDlkILyROrLqRgp2vvq5ND/s+Iovc5LZpbkXr8MyV5AXnaNaGrK/Jr
	F1vDnmjYZfFLb2XaJWuq5G/rB3YNVoOEGxC9B11K2A4wMaHq9aB89W3wMn8bti9Ora+pJP1SMkJ
	JN6EZUUh0kcWyumamL+6jYTEM2ixDNIGeMaI7Nvt5QBkEEeumCndN/Cpp+8Q5zPPz9kucW5ertN
	gMH/eSIPxL0wU87jOAjGiAGwID7R+dnkflEFbJd6BR0VH4dL9s3NGUu4LJqhN90JPwRGnjGs+4m
	gauk0aCT1w6R1jp8q/IM2lp3IqdFyZoJTxN3pBRra/drNVeIVJsfoayM/Xm/2nR1Ui9SfAtfWrE
	dDwmY40t0zjRTQNyXM+qD6EJi7+tC0O8h5PhgI/jdANSKCO16PR2Vi/dajCSzz0IBF+j2JfruxV
	GV8MEOzjZeV74+3cVT4SyD1FoYF94rdWSBX/LT8tGBcffr5d386KK+LeycGjUeP+x8FolTC6+K6
	GyuQ1ZTCqBfYAAA==
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr9035367eec.25.1796606066300;
        Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Magnus Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?
