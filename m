Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991895;
	b=egSmjCYyBzYSzL0y+Fm3ETxgo8jEoil5iZp3zD821EK6jgbiE0FJ/ThWYuTvHZB0Pijj
	 zcmycONFKQ4FIWOmw2ywK5Ef62SBeCHyh5mWaTOwXUWUs6DVjt68/0IlOrsoop9X7p2BL
	 76/2JvyeQ3wj9RpDrw+C1OMaujWUa5GKhXGkK2mfPWknlfUIsRfhwzB9FqL5gerHWW3Lx
	 ipc4udhWqYJp7uPbdo1/RDj06dufeSUzExw+/R29B0UxY903VMxBd4afzspasndo8gi3R
	 pL9+2U/Pc7P/kwgYZ89WBFH65RM4N8gRvYiByNtX+d3Mjm8v456ZXAic6J4lcI+zyxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991895;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cVPYe2z/zUW/Tt7HA9fjoniFqQI/QM8VomHGThMr59U=;
	b=UGlE+HFZywrjp3v83n9hyHyerg1kPtPO2lLBLBgZrn1c1uWUbvN3Y6opYC3Q2TU5wQKk
	 RbhBYz2ELXurSpAD7OCJkyju6/lLLGrTLKwV7cnUCWMHPAvp6LxPTAOtt18jNtZ2Xskl6
	 HzRjDO5yPdxxoA7SiymyLw+RxTnJMiZVDY+PA2wUsJoAODehxruUcEcFoeZAEvUVC2fbY
	 6BPBku5ioc8fypKqYccgxg5RcVckN+PJNb+m8KT+oWeZrQB1T8ZW6AXmo6Hf57wXbQMwE
	 xV0kqKKpC29FYKEY9ExWwQ0oBJnbKJ/nD6SbnZhmFJzhXDXcZ8+an/VgrXJk0tZm7Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=VPh0ra77;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B496606A31D;
	Fri, 11 Dec 2026 12:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B496606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=VPh0ra77
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=cVPYe2z/zUW/Tt7HA9fjoniFqQI/QM8VomHGThMr59U=; 
	b=VPh0ra77GVJ+kojpqNVYJ638hDD7ok3JPMW+iwOinm6Sc9ZKRt1CUr83KOZHrtDrzeBviqUc2Na
	ouucma2h33agGGj1dq5qG/6fGRiBtPxgFEpJg6+0VsJJYipdpKkw14sbR3UQMERXFXnKpIi7Iuk0o
	IbpSNrSwk+vIq2hT8w7WGynzKa4klws9zdi613cb9WdPY92LBxV4jOwvKPnjBgRW+rVlnxkwG0L8h
	uDrGuwDNN4Xa8cDo3xilV9XHJc3uafe8FpjnEv4LU6oHHj0Kz9KLIADhnHVcgMf9TYvE022/NMNz0
	GyorYkOvqsB5kYuDq7SmCzRjsWKp1HsgmZ3Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzgC-000000082wk-0zCb;
	Fri, 11 Dec 2026 20:24:53 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:24:52 +0800
Date: Fri, 11 Dec 2026 20:24:52 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Bruno Meneguele <bmeneg@redhat.com>
Cc: linux-crypto@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhilrajeev@nvidia.com,
	thierry.reding@kernel.org, jonathanh@nvidia.com, thuth@redhat.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] crypto: tegra - Fix empty message check on cmac final()
Message-ID: <axvrlG60sieWlpOA@gondor.apana.org.au>
References: <20261204022632.462133-1-bmeneg@redhat.com>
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
In-Reply-To: <20261204022632.462133-1-bmeneg@redhat.com>

On Thu, Dec 03, 2026 at 11:26:32PM -0300, Bruno Meneguele wrote:
> The fallback tfm is being called on tegra_cmac_do_final() with the assumption
> that the message with nbytes == 0 is empty, however tegra_cmac_do_update()
> always keeps the last block of the message, full or partial, in the residue
> buffer for tegra_cmac_do_final(), while req->nbytes is always set to 0 by
> crypto_ahash_final(), meaning we have a request with nbytes == 0 but
> residue.size > 0.
> 
> Checked on a NVIDIA Orin IGX system during its self-test:
> 
>   alg: ahash: tegra-se-cmac test failed (wrong result) on test vector 1,
>        cfg="init+update+final aligned buffer"
>   alg: self-tests for cmac(aes) using tegra-se-cmac failed (rc=-22)
> 
> And no self-tests failures after the patch applied. From /proc/crypto:
> 
>   driver       : tegra-se-cmac
>   module       : tegra_se
>   ...
>   selftest     : passed
> 
> This commit changes the check to use the residue size instead of req->nbytes and
> also free the residue buffer on the fallback path, which was being skipped,
> leaking it on every CMAC of an empty message.
> 
> Fixes: 0880bb3b00c8 ("crypto: tegra - Add Tegra Security Engine driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Thomas Huth <thuth@redhat.com>
> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
> ---
>  drivers/crypto/tegra/tegra-se-aes.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
