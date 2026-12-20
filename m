Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793933;
	b=IS28xuuCVovplI1wmYOZwZezzme2COGbjqbyoznKRS6dGCuRFlhCAz7P2w2t1DQX90So
	 XphVfr0CO8ZL6DC48psLC2+Vm/o0zMEW7MHEq9uAIiYYlpQ+5jGh/1T9Bbj403HSI7vcr
	 wG7F0og0zDxCZmsIFTTxv0HpyQgJPR6uJTqruq0M9l60tEYNiBLfnxp+s5Ur5ZXcr2P0a
	 uI8IYyaA6cf6wbqWNXx+PPeQKG1BzBwr0erxUpTFr0jelymjr4Babdi60JxztEYIsBVPc
	 7tUrLJtnx3Uzmp+lZ7zMF+gs2mDr7nsP/thHiiddB6fHVqXKNhSfnfrJQJ7z+IP0ALQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793933;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bKrQKMqP+TEMcMAkA3AU/xvgSZ4Kqgp2fnQaZOjaaXw=;
	b=pMwXstRl/jVSNG8mBVbXbpmAaudzQmvCLolKATQ71YiL83LAjkQYC4NCeRjcHDRp4jYH
	 dyHfD9k+Ek578ROF6WMpU9Bkfx6ASWY1Q5LBZPSTHRDrlhRxL4QWlLe5nbX23NNeUrMIl
	 /NOqmbm+zToZBfwzyebwYVZEQVuAwNKnOev1phoVwngZxeUP3V1E+QE4EES9XThk9tXgy
	 /le6fz8NUyNYPZ5xU59Z3+f0SS5bYTE+LUzeGRzWn6Sv7TeZQzx4raFPz89lYZrBY0MD9
	 kNvc6SB0ePnvqxvmrAx2qtdu6JU7SKQjhT81TFBgcx/9gzibPl6zCppyghzDWmnXFDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5n4pJce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940C2606A31A;
	Sun, 20 Dec 2026 19:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5n4pJce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA67C1F000DA;
	Sun, 20 Dec 2026 19:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793933;
	bh=bKrQKMqP+TEMcMAkA3AU/xvgSZ4Kqgp2fnQaZOjaaXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M5n4pJceV2Yg5VbfnsdmPCQLl8UM6LPfSCI+hZG6vyRwg//jfFMjnL0wZ0hPaYTr4
	 387CjyJv2kUvGqsceiHX8PCvJp44ud9AJfhqbsm8zqNuorsj75v3QxODIwc93/Wnaj
	 gElf0PtrU5hs7FU1pB/ansvNhHaw+afwewOeoHkP/KVn7KKogEWcQpdqo5IoOKc7Hb
	 v3zGB+zFytlrUpzxIJun4Skc2ElbYQNGmyXxLPSwhVzuiF7A/WOo9t7OxykVHNhflX
	 M6TOPE669mt+nKnSIsHWAzqdii7ltq3F0ccXkAUUDcQyc8XTr4faySjQm6UvjoVcje
	 /iMuP4p+T6sYg==
Message-ID: <sashiko-outbox-280636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] crypto: mxs-dcp - Register only the hashes with
 a software fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>, "Radu
 Solea" <radu.solea@nxp.com>, "Franck LENORMAND" <franck.lenormand@nxp.com>, "Leonard
 Crestez" <cdleonard@gmail.com>, "Marek Vasut" <marex@denx.de>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220190011.313877-3-tomaspaukrt@email.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
 <20261220190011.313877-3-tomaspaukrt@email.cz>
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
Date: Sun, 20 Dec 2026 19:12:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: mxs-dcp: IS_ENABLED() in mxs_dcp_probe() breaks
  modular hash fallbacks
--

commit 93dcc23e7529def9e1c02263054efeaa1ef92b52
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Register only the hashes with a software fallback

This commit clears the SHA-1 and SHA-256 capability bits in mxs_dcp_probe()
when CONFIG_CRYPTO_SHA1 or CONFIG_CRYPTO_SHA256 is disabled, so the driver
does not register hashes whose software fallback is absent.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index b418811675b2a..c329f275852c9 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c
> @@ -1177,6 +1177,12 @@ static int mxs_dcp_probe(struct platform_device *p=
dev)
>  	/* Register the various crypto algorithms. */
>  	sdcp->caps =3D readl(sdcp->base + MXS_DCP_CAPABILITY1);
> =20
> +	/* The core needs a software fallback for each hash. */
> +	if (!IS_ENABLED(CONFIG_CRYPTO_SHA1))
> +		sdcp->caps &=3D ~MXS_DCP_CAPABILITY1_SHA1;
> +	if (!IS_ENABLED(CONFIG_CRYPTO_SHA256))
> +		sdcp->caps &=3D ~MXS_DCP_CAPABILITY1_SHA256;

[Severity: Medium]
Should this use IS_REACHABLE() instead of IS_ENABLED()?

When mxs-dcp is built into the kernel (as in imx_v6_v7_defconfig and
mxs_defconfig) and CONFIG_CRYPTO_SHA1 or CONFIG_CRYPTO_SHA256 is built as a
module, IS_ENABLED() still evaluates to true.  mxs_dcp_probe() then
registers sha1-dcp or sha256-dcp before rootfs and modules are available.

When boot-time self-tests run via late_initcall(crypto_algapi_init),
crypto_ahash_init_tfm() fails to load the modular fallback with -ENOENT:

crypto/testmgr.c:__alg_test_hash() {
	...
	atfm =3D crypto_alloc_ahash(driver, type, mask);
	if (IS_ERR(atfm)) {
		if (PTR_ERR(atfm) =3D=3D -ENOENT)
			return 0;
	...
}

Returning 0 causes crypto_alg_tested() to clear CRYPTO_ALG_FIPS_INTERNAL
and mark the still-live DCP algorithm CRYPTO_ALG_TESTED without running any
test vectors.  Early-boot callers also fail with -ENOENT until the module
can be loaded.

Using IS_REACHABLE() prevents a built-in mxs-dcp from registering hashes
whose fallback is only a module, while still allowing a modular mxs-dcp to
use both built-in and modular fallbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220190011.3138=
77-1-tomaspaukrt@email.cz?part=3D2
