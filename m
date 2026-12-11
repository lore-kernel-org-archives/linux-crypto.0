Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991874;
	b=sdkdVSUNJ7030LGB9N7fb9DfDtFJJ97OV7S388CgcJ9YvMLFL94fNF150RTx0WP/39BI
	 tala22Xfw8ywjiDx85h9nQLZLb3JVHNkZi88jt8mte9f8CpT7uQ1IueqpT2ee2+iqoZ+V
	 1Z3xMJttAn9bo9lzTI6l6aujMYzl7RKSEJ4ru68wOMoMdIsORbgGNEDwR1n85ib+/b3dO
	 jLngyoCu3rOY/OzmIjmCUlTdO6MC+KwiWG01ep0oo9szTfMw6L+yVeNzpOebxGyg2BGdk
	 JMtshx44cQgKp3uwQLwPSyhv4Rkb7nhJwhNQtCacKM4ckKkOFu8q3CcG2rpbG709DFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991874;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=MTsLiuxXwnr3pJvPGioDm3+57Lttf/RnicYL6bS3dps=;
	b=bR7Z2cO+Y7DMUi2KAGBIwONvKBQAmudhDunGd+hJ1YFNdsqg0xNuNMLUNx3xg/ggxzbY
	 g3pvP1ChJ/KM+656xf3epb8hINIY+D55aA4AxeMVLPPuMeavCalui1Go3lu2eqF4598fQ
	 myExFBjzjsnY6XYLPNHrAT3C5QfY+kvYYMq78uryalb1r5rQcd/fvYjgm8X5em3JkDFUn
	 eSzXN0l++lrb+Zjq1GUAkqRhPFrvLhG2HG378HcKVpCNsg7Ns9mz1G0IOXj2XrB+l6OAd
	 siqRwA5FESZcw26sT/CavDQxwuc5iWLx3VHVnV3y0OO2iqD18hV8sEMqNQIy9JPzRoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b="i/GfAA5/";
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABCA606A32E;
	Fri, 11 Dec 2026 12:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABCA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=i/GfAA5/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=MTsLiuxXwnr3pJvPGioDm3+57Lttf/RnicYL6bS3dps=; 
	b=i/GfAA5/HKM12WvdlEGlgKaZWbkWNtPRXwunPPztGZzGn/23OteHS/uoe+4ZbwPygkCVaJUrD9t
	1QRX1P1U0s6AWe0LO2NGJU2oTD2lj2afkV++8OS8/p/nWFi3/y+Dx959AjN6UahwgfgmN5RQYtREi
	WryjQvmhlwJfA/CjPsqlZQLXzbUGbbB0WldsyEsmDE8IqOf6cyQFNra48qsKziqz+X385Kz39AGGY
	zuvU8K6KNc4gMMqE3xoJS0v5cQX42FQDfI0mf473tJYgUAVbVdqFQ3B8OOmHylXzm7de1T0+wspjx
	KhdFn8IEc4mW9cwxNrRzmXiKLIOP1VWR1p5w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzfn-000000082up-1Pzs;
	Fri, 11 Dec 2026 20:24:28 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:24:27 +0800
Date: Fri, 11 Dec 2026 20:24:27 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] crypto: chacha - Consolidate XChaCha initialization
Message-ID: <axvre_HIVdNbEPfx@gondor.apana.org.au>
References: <20261204014328.89592-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261204014328.89592-1-laveeshb@laveeshbansal.com>

On Thu, Dec 03, 2026 at 05:43:28PM -0800, Laveesh Bansal wrote:
> XChaCha initialization is repeated in three places. Each one derives a
> subkey with HChaCha from the key and the first 16 bytes of the nonce,
> then builds the ChaCha state from that subkey and the last 8 bytes of
> the nonce.
> 
> Add xchacha_init() to <crypto/chacha.h> and use it in all three. No
> functional change.
> 
> Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
> ---
> 
> Notes:
> 
> Changes in v2:
> Addressed v1 feedback:
> https://lore.kernel.org/all/20261203183340.GB2267@sol/
> I set the state words directly in xchacha_init() instead of going
> through a second chacha_init(). This drops the 'iv' buffer.
> 
> 1. This depends on the adiantum patches. I am sending it now so it can
>    be reviewed while they wait. I can resend once they are applied.
> 
> 2. I tested on arm64, x86_64 and s390x (all under QEMU).
>    The selftests and KUnit pass. The output of chacha20,
>    xchacha20 and xchacha12 is the same as before.
> 
> I used an LLM for research, the initial code, tests and a review
> pass. I made the final code changes and went through them myself.
> 
>  crypto/adiantum.c             | 25 +++----------------------
>  crypto/chacha.c               | 30 +++++++++++-------------------
>  include/crypto/chacha.h       | 25 +++++++++++++++++++++++++
>  lib/crypto/chacha20poly1305.c | 21 +++++----------------
>  4 files changed, 44 insertions(+), 57 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
