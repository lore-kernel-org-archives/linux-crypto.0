Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510038;
	b=5KcmPvo0bstTiVBCdsWLHpL3UmxijUU88G6k7/5YNwN5nOmdGdWL0PcKtIJb8bMS/rIg
	 gL3ftFwyqAqiz8Z9cQ9zMQHlAomii/P0GnQWDPf+0as82NmqQosHLv+ivwlWqxOCP25MG
	 5DNuCNnX6QxMSNDoHJXSOeApi3JZLVIxENNeOPeV+4TKDO3OgAoBaqSyl/9tAqOxbud20
	 Z2E60Yr9i/YZERvhI5T9caD+KHSAVP+ZNOuM5yjj9P6s6iCqiL008/fHDs6QiSn56KcCT
	 QwWV7lNuFHbvdisftiayOjvTuqUjjteB20YVC3SFBq45OXHcrMJNjLhlY0PLpnaiiYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510038;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Rw8hhSaqtGdtlSc1EKnyY3zgJ5ORJDSo9AMGuX7RZrc=;
	b=aanXzTjwgB9kr0cql/NBBS8jdwSiYsMC+qiQz3aoQZXmrll+a5TS7EXaZlrySbr5LGaM
	 omXAEGfPil2m9qC6zXRtUbGSfQiZoliczr40QXRYMau6elUuF9x1Q3mAhTJ5/AgtPiptn
	 cvvr/aMnb9hpsfPLIvXnyHq5mpm3B3z0y30VZDCBQPaJGV0nTP4LbKpHuc1pn8pMBDEeH
	 NVXjP+TdeVWNchgrh7MJXm0up8vvHsaH9wz7tEPpSmbDIJf2OoRgwteDmX3exRTI3mC8K
	 j7bq7c4oRsvwsmPo8x1m91iVxWrbztKvJ3NCq1+WUGoIWMz1fEW5M3r6+Zo0UOH1dnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=hBWtUj+M;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A41606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 12:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=hBWtUj+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=Rw8hhSaqtGdtlSc1EKnyY3zgJ5ORJDSo9AMGuX7RZrc=; 
	b=hBWtUj+MxQv5rjtEtnYhFoD8ee3nAn3Yfyu+aWkJn68azpPNPOwbqLPQxSG22BLj8WI4i9Q+fcR
	SglCwsYV+7b/JxbPTtY9PbLFVA/FNpEeYZFqzrYy8e1JkMFASD+QaDawk5JMWdDEfOiVn0vjLvw+J
	4dAUyEucQCOOsW9hlacJsb0tCvt0YxKlv0r2gfPnOIya4NRuLyIPuIZW3xUa4G5JTHZjTEwC5qlMz
	bf5G2AamuSHTong9gZp02l//vyLeXoLE2AAibMzCYZalWFBFWeUa9o98LZPMKz59m3WFiwKYCWjbJ
	QR6cDOM7uT9iZVPyR7KqjYtpLOzPZhJI218g==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xeATJ-0000000AKCW-3l0U;
	Thu, 17 Dec 2026 20:20:35 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Thu, 17 Dec 2026 20:20:33 +0800
Date: Thu, 17 Dec 2026 20:20:33 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Linus Walleij <linusw@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-crypto@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH] crypto: stm32/cryp - Use software for AES-CTR carry on
 Ux500
Message-ID: <ayPTkfOW0GWKmxRD@gondor.apana.org.au>
References: <20261211-ux500-crypto-fixes-v1-1-d312198e5eef@kernel.org>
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
In-Reply-To: <20261211-ux500-crypto-fixes-v1-1-d312198e5eef@kernel.org>

On Fri, Dec 11, 2026 at 09:43:21PM +0100, Linus Walleij wrote:
> DB8500 returns the wrong ciphertext for stm32-ctr-aes self-test
> vector 3.
> 
> The 496-byte request starts with the low counter word at 0xfffffffd.
> After three blocks the driver fails to carry into the upper 96 bits.
> 
> Use the synchronous software implementation for Ux500 requests whose
> low counter word wraps, including when only the returned IV needs the
> carry. Allocate and key the fallback with the CTR transform and give
> each request its own subrequest. All other requests use the existing
> hardware path.
> 
> Verified with CONFIG_CRYPTO_SELFTESTS_FULL on Janice and by comparing
> ciphertext and updated IVs across the carry boundary in both directions.
> 
> Fixes: 0b496efbd2d0 ("crypto: stm32/cryp - enable for use with Ux500")
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---
> The patch authoring was aided with an LLM.
> ---
>  drivers/crypto/stm32/Kconfig      |  2 ++
>  drivers/crypto/stm32/stm32-cryp.c | 76 +++++++++++++++++++++++++++++++++------
>  2 files changed, 68 insertions(+), 10 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
