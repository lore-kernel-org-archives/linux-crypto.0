Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204438;
	b=mPDQTCIumTJK5y4zsajlLLLbgeAEsLG1ZBhs8S/I4uE4tvIj1Fmz285Oz1KO4g8z91Ug
	 9Ib3WagHT+pxKtZz19DZCo0DsQoeAEEJunGuvF+n0vaYjpK80UElqtf4wdTVoWiuJ6X4g
	 ScUaaS4UsTVl9c+loUzjVviHKDRChaimPhAw7dZOymUY1eBpLOAEokIlwjAlcOHhmtX/E
	 OHDcxcQP4nViHDIof/ZUy+DX2a5/lP6FlF+Sl9JsQpyNqIsNlSI8btQpECJxWZm9Z/wQX
	 MmJCDS0zEtaDdgOiZHiz+okGjtSLOj3ZqvBI8nK4Nq6Eh+nMYoB5sVHtUp60xJuVaAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QoVOLzfY+xb3bNLwBRT6DO6jE7xvVYj0hYBnzi+4KLI=;
	b=SmL9tajA3krmGfN6SwDusA/oMm+7FwA5W+CUlFwrFCsZKjY0w6dlWnZFd2ernyhTK289
	 a1QyExHCPlgApsEEocgg+1svElTfBk9VTFg7TeouFy9Q1crGFd2nk+VM6kbjaS+Mbwi9q
	 QoECBmc0ENr96Ejv6In5PopImqyHqYY6ZfcS8pSTXILU/ZolHGjHOSiimCFgl2AU9rBTz
	 IQz9ULotUG+zoPJM35ATjM+2YjwYWWZSrkJCQVsKbpkvnYx9tuBE+s7w7P4uydPi3tDIP
	 eu0qzY4TT7QzkbRm6EwvOmUuv7ncVbe+yBbP9EpwM6EYHi1Yaq4ixRv0eJ3QE5b1Abw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKrwifGo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDF2606A31A;
	Fri, 25 Dec 2026 13:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKrwifGo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89B2D1F000D9;
	Fri, 25 Dec 2026 13:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798204438;
	bh=QoVOLzfY+xb3bNLwBRT6DO6jE7xvVYj0hYBnzi+4KLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EKrwifGoaFbY8P4jZuVfG3zv/xtM3e6tyPiMwmrwKtKRtSQvsFw/1n87HQ6KqpWQ0
	 kiLF8Onb+AZR0+1RvhWmkLh4pNmCkvlQJuQ05xqKLE1QWokxYexbE98PoXtnD5xkVQ
	 5QxzXRs7pg+5e1LUmQo/ka62V5Ze0THb7ZHRWOZhMab7THUoVOZuisC9cRqb4GTkXY
	 bT6LVuJSKKbzNWRhLAYb8eCJ79WrHbJ7P6ARU9Jaw4Cfz0SoW0XJx5Ynn19ld2G9Pt
	 dy/OXq3UwKfq1KWAIroojrnkM6+Il3qWS1MixqI0b+h+PR34PnOnByYUOw5sQBADiO
	 7eGGJKIvgbeFg==
Message-ID: <sashiko-outbox-288263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] crypto: mxs-dcp - Add a new implementation of
 the hashes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Frank Li" <Frank.Li@nxp.com>, "Sascha
 Hauer" <s.hauer@pengutronix.de>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Fabio
 Estevam" <festevam@gmail.com>, "Radu Solea" <radu.solea@nxp.com>, "Franck
 LENORMAND" <franck.lenormand@nxp.com>, "Leonard Crestez" <cdleonard@gmail.com>, "Marek
 Vasut" <marex@denx.de>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225124926.3025114-7-tomaspaukrt@email.cz>
References: <20261225124926.3025114-1-tomaspaukrt@email.cz>
 <20261225124926.3025114-7-tomaspaukrt@email.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 13:13:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] crypto: mxs-dcp: IS_ENABLED() registers built-in SHA with
  modular fallback
- [Medium] crypto: mxs-dcp: incomplete hibernation restore via
  dcp_chan_start()
- [Low] crypto: mxs-dcp: unlocked writes to sdcp->caps race with
  dcp_init_hw()
--

commit a467fa2ec65ecead7b125d57a89793301a55f36e
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Add a new implementation of the hashes

This commit re-adds SHA-1 and SHA-256 support to the mxs-dcp driver by
keeping per-request hash state and enabling hardware context switching,
falling back to software for empty or large messages.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index c1f7842972a16..dc33cffa84776 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c

[ ... ]

> @@ -235,6 +279,12 @@ static void dcp_chan_start(struct dcp *sdcp, int cha=
n)
>  	struct dcp_channel *ch =3D &sdcp->chan[chan];
>  	struct dcp_slot *slot =3D &ch->slot[ch->first];
> =20
> +	if (ch->ops->load)
> +		ch->ops->load(sdcp, slot);
> +
> +	/* After hibernation, the address set by another kernel can be here. */
> +	writel(dcp_phys(sdcp, sdcp->coh->context), sdcp->base + MXS_DCP_CONTEXT=
);

[Severity: Medium]
Is rewriting MXS_DCP_CONTEXT in dcp_chan_start() sufficient after
hibernation?

Because mxs_dcp_driver has no dev_pm_ops, dcp_init_hw() never runs on
restore.  If the boot kernel probed mxs-dcp without SHA enabled,
MXS_DCP_CTRL stays in MXS_DCP_CTRL_ENABLE_CONTEXT_CACHING mode, so
multi-chunk or concurrent SHA requests will silently return wrong digests.

If the boot kernel did not probe mxs-dcp at all, MXS_DCP_CTRL and
MXS_DCP_CHANNELCTRL remain disabled and the first transfer times out.
Writing the block-global MXS_DCP_CONTEXT on every channel start also
touches it while the sibling channel may be actively running DMA.

Adding dev_pm_ops to quiesce DMA on freeze and call dcp_init_hw() on
restore, with MXS_DCP_CONTEXT initialized once in dcp_init_hw(), would
avoid these issues.

[ ... ]

> @@ -1084,6 +1458,28 @@ static int mxs_dcp_probe(struct platform_device *p=
dev)
>  	/* Register the various crypto algorithms. */
>  	sdcp->caps =3D readl(sdcp->base + MXS_DCP_CAPABILITY1);
> =20
> +	/*
> +	 * The hashes do not support the layout of the context on i.MX23. Old
> +	 * device trees of i.MX28 list both compatible strings.
> +	 */
> +	if (!of_device_is_compatible(dev->of_node, "fsl,imx28-dcp"))
> +		sdcp->caps &=3D ~DCP_CAPS_SHA;
> +
> +	/* The core needs a software fallback for each hash. */
> +	if (!IS_ENABLED(CONFIG_CRYPTO_SHA1))
> +		sdcp->caps &=3D ~MXS_DCP_CAPABILITY1_SHA1;
> +	if (!IS_ENABLED(CONFIG_CRYPTO_SHA256))
> +		sdcp->caps &=3D ~MXS_DCP_CAPABILITY1_SHA256;

[Severity: Medium]
Should these checks use IS_REACHABLE() instead of IS_ENABLED()?

Because CRYPTO_DEV_MXS_DCP does not select CRYPTO_SHA1 or CRYPTO_SHA256,
a kernel can be built with CRYPTO_DEV_MXS_DCP=3Dy and modular SHA fallbacks.
IS_ENABLED() still evaluates to true, registering sha1-dcp and sha256-dcp
even though crypto_ahash_init_tfm() fails with -ENOENT before modules can
be loaded.

As a result, early-boot callers requesting sha1 or sha256 fail with -ENOENT,
and __alg_test_hash() treats -ENOENT as a pass so crypto_alg_tested()
marks the algorithms as CRYPTO_ALG_TESTED without running any test vectors.

[ ... ]

> @@ -1094,6 +1490,24 @@ static int mxs_dcp_probe(struct platform_device *p=
dev)
>  		}
>  	}
> =20
> +	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA1) {
> +		ret =3D crypto_register_ahash(&dcp_sha1_alg);
> +		if (ret) {
> +			dev_err(dev, "Failed to register %s hash!\n",
> +				dcp_sha1_alg.halg.base.cra_name);
> +			sdcp->caps &=3D ~MXS_DCP_CAPABILITY1_SHA1;
> +		}
> +	}
> +
> +	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA256) {
> +		ret =3D crypto_register_ahash(&dcp_sha256_alg);
> +		if (ret) {
> +			dev_err(dev, "Failed to register %s hash!\n",
> +				dcp_sha256_alg.halg.base.cra_name);
> +			sdcp->caps &=3D ~MXS_DCP_CAPABILITY1_SHA256;
> +		}
> +	}

[Severity: Low]
Can these unlocked updates to sdcp->caps race with dcp_init_hw()?

Once crypto_register_skciphers() publishes dcp_aes_algs, a request timeout
or error can trigger dcp_recover() -> dcp_init_hw() under sdcp->lock while
mxs_dcp_probe() is still clearing failed hash capability bits:

CPU0 (probe)                      CPU1 (BH work)
mxs_dcp_probe()
  crypto_register_skciphers(...)
  crypto_register_ahash(...)
    (fails)                       mxs_dcp_done_work()
                                    spin_lock_bh(&sdcp->lock)
                                    dcp_recover()
                                      dcp_init_hw()
  sdcp->caps &=3D ~...;               if (sdcp->caps & DCP_CAPS_SHA)
    <-- data race on sdcp->caps

Storing the context-switching mode in a read-only flag set before
registering algorithms, or holding sdcp->lock around the sdcp->caps
updates, would avoid the data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225124926.3025=
114-1-tomaspaukrt@email.cz?part=3D6
