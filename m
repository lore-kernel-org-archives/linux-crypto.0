Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668021;
	b=BuiwOqAHlQadEOdbE+wwSBAVdk5MUJ7iTTd6subnSrGph8hdCva8hdNZ8a6gLM0TQTdp
	 f3OQVTaL8r3Aa7lEvNxd+93wauI5kgebtR3K3slh5uUtcJ4puz3/059rb21h490MYaXqh
	 OKdeZKba4BDVtjtvHkRnmE7SxWbKsOPA0kgnPoz8gGSw/0FQDYdnkNflm2j4zFI4RwSMT
	 mxloJOKx8IkXo7IJVq8nkYxS8aTWatl6UiVZRc7nD62MXo4HpbzK4rb5THVOBXNwjqYtV
	 QBG92C9sn9y1MI9y4DlMczSEpg6+tdhQ2fTqYDA29O2pthcJt/j3MGED89uPFKcGHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668021;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z53+WZQg9t4+m+5QDqUCv/LNjUZOFz4rxercQvsP/sI=;
	b=KweGStEb3itdrw7wYKdoKU+8VJq7WvGYM6u2N8pCqlaMjAQe24ecE3u26T51VfPrzyTG
	 LJvTy3xqar54W17/8N38C7VGwS84A4zjKjp6yF7z5jS8r0P4gahZ/gweYIlw1gccu5oQL
	 0TWL0V5Zdi9H8Oo7W9DBmb/nb/ski8+dUJZq6hYqCLOPBzKa9AgpALTqylW4p7m3SeVzC
	 cEiiJzxOKRdpw06R0diwhBg/7tjZkau98bZS1GyGRtuYeDeX34EUFlgXYJZIpT39LGy4q
	 dw76ssokYp1M6WSFP6Ld1Ozg7/MK9A1/Re2pnONHx3FDCkfjN9zSMiqKwf871MDGZ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCTUGi+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F70D606A33F;
	Mon,  7 Dec 2026 18:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCTUGi+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04801F00936;
	Mon,  7 Dec 2026 18:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668021;
	bh=Z53+WZQg9t4+m+5QDqUCv/LNjUZOFz4rxercQvsP/sI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VCTUGi+Qe9DbYH+gV9w+Y1vLAQrRaBLunce/qgvWn1HCgE9AycBBFo9pcSrJbRZHv
	 v7JTymsLqIwu9sUn0ULZBwBMo5yyNXyHui+9WcWbPT7UCoQzOpNklyYciLd8A4H6SY
	 evLQgrTjN4n2W1nuXo064hNZccZyL5/AaMciAvXMFcEx7VmZKRqCjfYPH11vsZevDh
	 3ZBw0vGFhyi4oCCVlsxAPNJNktAkEUIZVmIzcbv/PHUNPiiRCO+c/jcKjE2cjwW1xq
	 xy/7dyx81/LoL+zxhZoRAH7YB3wAZ11CKY4hVAdn/DqrAO7Dxl/d5g6M+1bwIz7wYS
	 fbqTrtTkW4Dwg==
Date: Mon, 7 Dec 2026 18:26:59 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: Add an Adiantum library
Message-ID: <20261207182659.GA1010416@google.com>
References: <20261207180601.58663-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261207180601.58663-1-laveeshb@laveeshbansal.com>

On Mon, Dec 07, 2026 at 10:05:59AM -0800, Laveesh Bansal wrote:
> Adiantum can only be used through the crypto API at the moment. In this
> series I add a library interface for it similar to the one for AES-XTS.
> I also converted crypto/adiantum.c to use it.
> 
> I used an LLM to help me with the research, the initial code, tests and
> reviews. I did the final changes and reviews myself.
> 
> Laveesh Bansal (2):
>   lib/crypto: Add an Adiantum library
>   lib/crypto: tests: Add KUnit test suite for Adiantum

Thanks for working on this!  Just FYI, it might be a couple weeks before
I properly take a look at this.  The 7.5 merge window is coming up soon,
so my priority at the moment is getting other changes ready for that (as
well as the many other things going on at the moment).  Also, the
earlier adiantum changes have already been applied to cryptodev rather
than libcrypto-next, so before building on top of them in libcrypto-next
they'll need to reach mainline first.

- Eric
