Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991309;
	b=tXN5H1g7Lbadsr5wtsFYcbN+ekXk9yKB4DieMChdIqBGwJ2gSJq31JVvev9kJoFx0ltn
	 uRei2gf8Mr2M3V73F35fqTq1gTWEDqzfYYU4IaTKzNrC+Jsv/6GXwJc2V9qlD+ciiIO4+
	 WNqBihihakLs/w9AGbuyvNhEbyVat8VxT/hKOM/DyOraPF+BX77nPyl463Qh473QdW64Z
	 cMVODepIoQ5yMvR3QWTZvOHG6vxX97pT3NYxphlRAnY7JkHRxliq0ecik15W8e6fedWik
	 GHjky+SL2VixX4uGgXZU2oHv5vzisudR8r7YcvmY2FACh2UVazNX9jHnskXfwFHifVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991309;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yb9oUm57pCFY8WnbRPuLDs0yDIWTJVEqTMtrzj3gPrM=;
	b=AmKwGs4Abk9XICCgttaSb6N120ercEyXSvlBW8xQ+AhsCys9UDpdzfDSKwiE7Q4xzYSi
	 9whd1WcIH91uLAjbKdsoXiXZQ9nQXwvDEh0jhUGPxHthIij9q8X9j8XHmFbxPGz7ESxIh
	 GtDm/WBpeV4MUN4ArsJ1NH+UF6V8rAr3KBN1JDw929Wz5CdHojDTF3j51ZU/TStXFuuo1
	 gcG63Vjssan5gXKt48phvz6qQd9jGvB4P/AgwLPZiTrUhvJtz8R149/HWDpdaWk5KEVJS
	 9jpT6DQSLN5GGdr5Uzm5dlfS+OC2PppCa6TwNUDsY0L3Elx1OG0iO+HCJMr2w9jG19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b="R5t+k/Wu";
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB449606A33E;
	Fri, 11 Dec 2026 12:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB449606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=R5t+k/Wu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=yb9oUm57pCFY8WnbRPuLDs0yDIWTJVEqTMtrzj3gPrM=; 
	b=R5t+k/WuUZ3g4qjxVu/p/tCicRVZvY0H2CuAIC0KmVSA8m0aZXYjA4i9BXfKGx3r3Yz0Fj0oOOv
	EoVLpAawk/oB4MF14HuizGvmfQJ50cUjGXVNwv7ML0w8435hORscn1eg/ydXGDOvrIPg0XkmiGrIs
	66p/MxTipK13y6FW+g0ngfTl6O1Xwt5QuISqhe5GO3WIhA7V68vSJXSsj4RQs/5wZSmM/7MeZN3iS
	roG9HjbTt0Vq4rhSgWDJbHA5CMwoK67J6ys62HU20wwik5d4IRMRqdNM7UfxsCGDpd0HyqVbEz25O
	nqL6JQL43dFNyfaPJ80oaBHqTUbEFpHi3WKQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzWj-000000082gm-1sMM;
	Fri, 11 Dec 2026 20:15:06 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:15:05 +0800
Date: Fri, 11 Dec 2026 20:15:05 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Pengpeng Hou <hppiscas@163.com>
Cc: davem@davemloft.net, linux-crypto@vger.kernel.org, ebiggers@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: aegis128 - select the skcipher API
Message-ID: <axvpSTEZe5chf-iu@gondor.apana.org.au>
References: <20261130123611.72886-1-hppiscas@163.com>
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
In-Reply-To: <20261130123611.72886-1-hppiscas@163.com>

On Mon, Nov 30, 2026 at 08:36:11PM +0800, Pengpeng Hou wrote:
> The generic AEGIS-128 implementation uses
> skcipher_walk_aead_encrypt(), skcipher_walk_aead_decrypt() and
> skcipher_walk_done(), but CRYPTO_AEGIS128 does not select their
> provider.
> 
> The AEAD dependency previously selected CRYPTO_NULL2, which in turn
> selected CRYPTO_SKCIPHER2. Splitting geniv into its own Kconfig
> option removed that indirect dependency. AEGIS-128 can now be
> enabled without the skcipher implementation at the linkage level it
> needs and fail to link.
> 
> Select CRYPTO_SKCIPHER to provide the walk helpers at the required
> linkage level.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: ba51738fa789 ("crypto: geniv - Split geniv out of AEAD Kconfig option")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>  crypto/Kconfig | 1 +
>  1 file changed, 1 insertion(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
