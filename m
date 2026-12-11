Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986781;
	b=Y9LAyh7+fs4xHYys6EUv77YL+Es4rGuYdgj9Yc+KFbzmMxGbTxtABNV8rr4O3E8bdTsi
	 QN1GhWD62Cv7zKUS9PyR+oVKe12gKnLDDvrx2ryDluu6Fr1bHkAuC8wYfLi5b/Tv6mYbK
	 IVT8LHjdWda0U5ue/4kktsXoL2FDIzRSWy+oSzZbnT5lHG2ygumOVevKRHSI6PfM4tFeA
	 NOus2iFZjAAx464uCDgOYdp19myh0oCQeAfOXHMkDR322PjU9LDF+bNoA5EdaKUWjQRLn
	 vvEzpHIt7nv+GHz4PhySamtvjOHZB7ZguQDr3MRdrUA8mJqbG1vGAXXSBpKF/pH/aww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986781;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Newsgroups;
	bh=7/btWUxh/F7lwT2/QfvsPkTNC0wnur0md5rV1W44tJo=;
	b=UWAN6n9M8weKQG375wiP+A+CpotWk6gEiyAh9eQgPJHQdyXbFeh7q505XCSbH5C8Rvqh
	 ZxHo+mQl8XyvwXupq56lox1iySWmX2BxcHkOI2oxngVvQ7nVxx6RHZtK1bAsjKJQ8Xzb5
	 JFsERzrUohFgDNlWmYj6h6UUBYFG9gWjXjdgXrHu5yrMX2EngA8y8yVcJ5BBVAuhlCm+7
	 zhjHl9EdvOB52b/zNn25QEO7owf0sust+RP1VhDizpumqBYznutd6aZ1sH9OESKkX8h9H
	 nKgNph28sGAHjp73lH8mNk6ND+yq9S1sF7nAHp1Ge1ne9ErZdeCIM/YdumeP6A6YZBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=AD5VE7sX;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5C0606A32F;
	Fri, 11 Dec 2026 10:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5C0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=AD5VE7sX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:from:
	content-type:references:reply-to;
	bh=7/btWUxh/F7lwT2/QfvsPkTNC0wnur0md5rV1W44tJo=; b=AD5VE7sXaV/EbwoiyJYH8hLJKS
	mpYmbB0RLDwaoDfGNcTlXEw6RwZSOfbAEeKqZCzecdWYFUTxVmjlxaTR2SdcTloDNNVstri277vfh
	MbACPLsu1VuZYejw2XcA2RVabveuQDGazQrRAwjyAuri1rOSyAl0xpBhOqUza+a2QdEdhr4M33Rkz
	G2qBfWdR1b25vzm1x6NlS6Va35vNrkMRPoepctocCaOVgUJq5TwjcJc6i+AIbxef3UEGczui0yPOg
	+aeZuXkxXzk6WrpN1EiqDchpwcEQEsBSrP/Piydcpmx0s1TuMNNDgD9DRyJ0/w2OYlTL1yjUlHmRu
	VjFWipFQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xbyLY-000000081NH-36qH;
	Fri, 11 Dec 2026 18:59:29 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 11 Dec 2026 18:59:28 +0800
Date: Fri, 11 Dec 2026 18:59:28 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-crypto@vger.kernel.org, davem@davemloft.net, jhsiao@amcc.com,
	rosenp@gmail.com, chunkeey@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH 2/8] crypto: amcc - fix missing DMA memory barriers in
 descriptor handling
Message-ID: <axvXkPATvIxQmSCJ@gondor.apana.org.au>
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
In-Reply-To: <20261127040423.1023233-3-rosenp@gmail.com>
X-Newsgroups: apana.lists.os.linux.cryptoapi

Rosen Penev <rosenp@gmail.com> wrote:
>
> diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
> index 7a1ababd9198..e28e836c4f35 100644
> --- a/drivers/crypto/amcc/crypto4xx_core.c
> +++ b/drivers/crypto/amcc/crypto4xx_core.c
> @@ -767,6 +767,12 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
>        spin_unlock_irqrestore(&dev->core_dev->lock, flags);
> 
>        pd = &dev->pdr[pd_entry];
> +       /*
> +        * pd_ctl still holds PE_DONE from this entry's previous use. Clear
> +        * it before the entry is marked in use below, or the completion
> +        * handler would take the half-built descriptor as finished.
> +        */
> +       WRITE_ONCE(pd->pd_ctl.w, 0);
>        pd->sa_len = sa_len;
> 
>        pd_uinfo = &dev->pdr_uinfo[pd_entry];
> @@ -876,11 +882,21 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
>                }
>        }
> 
> +       pd->pd_ctl_len.w = 0x00400000 | (assoclen + datalen);
> +       /* Pairs with smp_rmb() in crypto4xx_bh_tasklet_cb(). */
> +       smp_wmb();
> +       WRITE_ONCE(pd_uinfo->state,
> +                  PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0));

Please avoid using open-coded smp_wmb/smp_rmb in new code.

Instead use smp_store_release and smp_load_acquire:

	smp_store_release(pd_uinfo->state,
			  PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0));

> +               if (!(READ_ONCE(pd_uinfo->state) & PD_ENTRY_INUSE))
>                        break;
> -               }
> +               /*
> +                * Pairs with smp_wmb() in crypto4xx_build_pd(): an in-use
> +                * entry has its stale PE_DONE cleared.
> +                */
> +               smp_rmb();

	if (!smp_load_acquire(pd_uinfo->state) & PD_ENTRY_INUSE)
		break;

I wish Sashiko could pick this up in future.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
