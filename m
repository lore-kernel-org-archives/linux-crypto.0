Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991303;
	b=MsXUqG1EF1dhrvzOmPKfBZ9Nw9J2zrYxFuyxBp68MWW42Q1jMU8XRvb9JFbqHw64ijA2
	 qbqmGeI8SkVm8Fh4FSlLgNs47UQOOJ57YCNLH/lDQ5n8Ygfgk1lM7jvzi/XeA7j78nd9l
	 bD1Xw4kfif247kPheafNGZAg5WVlMwFJXQJqAddoBb6WttJtG+k1FZA8KpoZJuDt+sRUk
	 mqiTLdjr3cEtl20r0dSBuhYY3JaWcZQkqtNPq94lIsGyGZOgbJcn/Cha2mdNKGSqJAQtp
	 ASKcq3eiZZ4p2husCZbCCrLEM+HuqCnTwxmgXhajUWzWzW4QbCM0DXMtCZk1H4iZVRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991303;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zvnRIoCqzMpzpZYsP+nfx2VOUzOij2qG44tXq0ehq3s=;
	b=dJSfjHdbucu1nbjciAhUBM5k7yHp1rxiuHd5e41nFR3wSz+5eJ6Mvaa5n3+CNyDlZpSp
	 OeASXnzX1wMIGk9Gz9frL+Fy3EzfqqZAsAQPsdTmIK6VzBL1eFCAze7vu/dOymUbr2p6q
	 BVVklnsPUU4xF3AAChKSLTbUGQ65N7pRdFu3hF9yNzdsKh95RtCvTjVnqRBk8KKzsdoCq
	 VIauHF+D0Ypvd8hxhhxPwdzN2Ew04vORrxDRaExEJkjxwYl1E1dgFrv3i9O1WTa/CMuX5
	 myjPCfdgtrpsUcNogbrRhPEmNnM3OlJzV7DLeBjL+LYqswePZH2/nZP7DM429Iv1NAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=EKmGk2se;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9B3606A32D;
	Fri, 11 Dec 2026 12:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D9B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=EKmGk2se
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=zvnRIoCqzMpzpZYsP+nfx2VOUzOij2qG44tXq0ehq3s=; 
	b=EKmGk2se+1H3Uq9zjzqC/1wTPKTwrzniuZA1lqtM23MK/OX7e+kAdNE1WBJ0BvBqo6vzib0vlsn
	1ibehkO0yrtR1njGb+p4xDAdYVW7cD6RbsENF1Pe2eXpndL7p1KwC0GAj3CKJnEgMe5Um9eZENetA
	F1AZn0xUVBH5oXgj/4/SJmT5zLkMaHzVaNj8dlDEFu40tvKmuyiN+vkpCnkngTcIBOb72hLRacPPG
	ip4BYDYJ6agANLTCHaccsHb2q49ArmgxJWEL5wLufxdH2MlaLf/Aw5TmMBQNf1KIYSKXAEFoMLObg
	9PTwxaGpZ6tUvQzW21PZn8MkQ3eHpIkJAWkg==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbzWc-000000082gb-3p2r;
	Fri, 11 Dec 2026 20:15:00 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 20:14:58 +0800
Date: Fri, 11 Dec 2026 20:14:58 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Pengpeng Hou <hppiscas@163.com>
Cc: gcherian@marvell.com, davem@davemloft.net, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: cavium/cpt - select the skcipher API
Message-ID: <axvpQiCDWOUEfLnw@gondor.apana.org.au>
References: <20261130123329.72253-1-hppiscas@163.com>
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
In-Reply-To: <20261130123329.72253-1-hppiscas@163.com>

On Mon, Nov 30, 2026 at 08:33:29PM +0800, Pengpeng Hou wrote:
> The CPT virtual-function driver registers skcipher algorithms with
> crypto_register_skciphers(), but CAVIUM_CPT does not select the
> skcipher API. A built-in CPT driver can consequently reference a
> modular skcipher provider and fail to link.
> 
> Select CRYPTO_SKCIPHER from the driver that registers those
> algorithms.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: ac0d3d130f90 ("crypto: cavium/cpt - switch to skcipher API")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>  drivers/crypto/cavium/cpt/Kconfig | 1 +
>  1 file changed, 1 insertion(+)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
