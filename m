Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992196;
	b=u5a44ElE3V0+SWv2l4KBNpzyXJZNcZfWog3THYCdxgN64ki2Iy3RXvya135PkAEhvddx
	 il6ENaeOMoD2Fie1VLhMvmfLg7lbaPTyFUNmxaFX1oGbcF9o0h0rmFEX0OtiAPgbJTmCW
	 783xBYcZbmB+APlgD5NQJLlEuUv9f9D4WgWfuWs74abc8rgDL7zenbzo8WUmSJSELQz97
	 AGwmlTBA/dbj+UHRSS7YSlohKT/h6KHc5PrUz5oEZDqMjI+8fSZ34uI8YAOJoaI5BwG/1
	 lj5+GjmFKMzFYmtvHR/5T1CCbXNFDWEcfePdeKZ2R3PZPYHFqjXrIB6hag8mHmnFWLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992196;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=i0TfuzQKRw5j7HxxV5PNKfqh/hv5G9b9JNap7lqy+wc=;
	b=ya5wq0LbOT8oL0QZEChRG0IXOM9n+5X14XAbGgRtwdYm5WwwIHKEu+NdO4i9lKXVJwcr
	 nCUL6TExytYtTEddPwPQstfB4lviIHvWXPbXxRcBoVKvntkZVX+FAyNxd1z3GIk7PTzQ0
	 qClLUDG5os0p613X3e1Uz7f7ubuA8edNzoo5ChIMr75CwlKs0sHpmX14gkX2TWMFpr91A
	 /kb9MMkbbJ5rBIDwc1tSYETFVgTlU65Hh0GFrko3asFa9XmwV7ngqc4lVOX2hhmRCz+B1
	 NLeG+l2KiwuS8UHUnVbD5zbSxTMzv8E/frjB/iWLTgsgSKEh213YUSshAVUuY8lHAtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=mruxUE+h;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED49606A31A;
	Fri, 11 Dec 2026 12:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=mruxUE+h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=i0TfuzQKRw5j7HxxV5PNKfqh/hv5G9b9JNap7lqy+wc=; 
	b=mruxUE+hG6/AY+cN4pLx2gRgb5R+J8DOFJS9MLJOl94PCPoKgnKnzalhF9nMk6tBF+HnP8AAEzE
	ZrpzxSTEP18FX6WW4e8xjKFklI6m0FPEmvd6BJkRSb6RglC0ZHxO2QYziJnk74dAp4zA5Sn3Q8+Um
	fJeXjNYyJE6s4uujnHTJF305o/a3jM6S42EfKlh2a5nRIrFg6Sf4e682YnF8Ck5zIRo//BT04WuKu
	jQWJM2LrEoGqD+ffP5aj15ohLC7HVvJm1F+dl4sPNerUvhR/z2we9JhLbrAq2zT4uwGWAc1jtPNH4
	Bj/9QonlW0F5KW6tCOI8qTC7+MQ+xORrW56Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzl2-0000000838A-0J3Y;
	Fri, 11 Dec 2026 20:29:53 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:29:52 +0800
Date: Fri, 11 Dec 2026 20:29:52 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: giovanni.cabiddu@intel.com, davem@davemloft.net,
	tadeusz.struk@intel.com, bruce.w.allan@intel.com,
	john.griffin@intel.com, qat-linux@intel.com,
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: qat - Fix potential bank resource leaks on
 initialization failure
Message-ID: <axvswJLMfykWCrcj@gondor.apana.org.au>
References: <20261206014236.3413217-1-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261206014236.3413217-1-202300460064@mail.sdu.edu.cn>

On Sun, Dec 06, 2026 at 09:42:36AM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> If a later bank fails to initialize, transport setup frees the bank
> array without releasing the rings and inflight counters of earlier
> banks. The failing bank already unwinds its own allocations.
> 
> Clean up the successfully initialized banks before freeing the array.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: a672a9dc872e ("crypto: qat - Intel(R) QAT transport code")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/crypto/intel/qat/qat_common/adf_transport.c | 4 ++++
>  1 file changed, 4 insertions(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
