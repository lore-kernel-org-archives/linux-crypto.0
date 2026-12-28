Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456508;
	b=A8pcV9h0ivOKkZqG4nsIoc1bckgJBbWdKJB+s74tQKysdv/1l9f9mXRtRRPubcJoS3Oz
	 N9Ova8hVFp1aeNIn8bkZmNSZE0f9WPHFSIed+MPCicn514ihqG/HEX1idG+GsBDchPUhP
	 uGqNE5iwOkkgVIVeRHXe3pOABVvxBn2H9LhI8vWtESqrPv/O+grnPoVuZnxRe/4I2yxyj
	 3SM+0UaDpenNA7jglcrl3bhMFlOIX5YXUsTRcyIGfWuls7nutTBirwo2kUzBheobqYFz/
	 0TZZzgAwjm2noCn1H2nR/xty7FZZ+UMkoGCI209B/tiOfzgmHFmKFBuiPytIoLe1G6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7JtvFgLzMNEI1zRy8RzWXxiOaB6dZlyYI5OB3W2IQWk=;
	b=P6OnbQn4TSheqnrgKroWcGU779Ndf64c6s97xr3/wf8tp94z7lHtHGPyQmkb5Bmo3NIn
	 Zxw2BjqyAkk8zqFXSNFSL0hNgA9J3kD/qvWjw6TrJrhZ7YaL2WVjS3q5f2ViadN1XDIEl
	 1Z2sEKPofTu21p7eLQ2ywSZFlCVzF6zBapjl8SIytvvO6QGOGCs6X8lAqQfNxUDilT7DG
	 0itpIQ0aFpWJ5q8TP7tos228GEeWXgPe7cn/fIQIejWOrN6YxRm+lRkx2glfdbGnhGuWt
	 iWLYYVHq04ow+lEDrOvA3rg8r8NtwbhBJHFGIYES57vIQXAJk0OYpUzuQw6lpXJ2xHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8KSAKAd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FACB606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8KSAKAd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E52B61F000DA;
	Mon, 28 Dec 2026 11:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456508;
	bh=7JtvFgLzMNEI1zRy8RzWXxiOaB6dZlyYI5OB3W2IQWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R8KSAKAdBYoOiSaPHovt5Qad1VbP/50Jb/Hp0GR2rwxf+DFF0hok4mnw4NsO0eaJS
	 0r4J8lITbe+EhbE+2/ePwBp3ngyl7obHUlklfldvK9pFvPfwCwd8EVchOSinV/2OOx
	 +FrmIvhd0q8dcmrcFViqIvVfwdIM8PSMmYcaAyQKCQAKAJfxhvdCmtUvrSw3QaDLCj
	 W3sxM9LBljKUERNRsSSCtsb/rA4aSxVOBHLGzOJjbWD1ZuyWMa055a1P+Fpl5bmtbU
	 tBpGgMrq5B425KTXqFKF5/EmM3zWf5YzfHq0lUD+Lv9I53e9lqgkWGEOnNfWaYuGTL
	 QYANHqeEc717Q==
Message-ID: <sashiko-outbox-290288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 25/25] crypto: sa2ul - add SA3UL_CM AES support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manorit Chawdhry" <m-chawdhry@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, Keerthy <j-keerthy@ti.com>, "Colin Ian
 King" <colin.i.king@gmail.com>
Cc: "Andrew Davis" <afd@ti.com>, "Pratham T" <t-pratham@ti.com>, "Kamlesh
 Gurudasani" <kamlesh@ti.com>, "Udit Kumar" <u-kumar1@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-25-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
 <20261228-b4-upstream-sa2ul-cleanup-v3-25-851e10a43d67@ti.com>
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
Date: Mon, 28 Dec 2026 11:15:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] crypto: sa2ul: missing PM resume callback to re-prime
  SA3UL_CM after power-up
- [Low] crypto: sa2ul: missing MMIO readback before
  sa_aes_cm_trng_prime() DMA
- [Low] crypto: sa2ul: host-endian memcpy() of round keys in
  sa_aes_inv_key()
--

commit c8ed9fa01766a36ca430d686058776558101bcf2
Author: Manorit Chawdhry <m-chawdhry@ti.com>

crypto: sa2ul - add SA3UL_CM AES support

This commit adds SA3UL_CM revision 3.1 support by computing an extra round
15 key-schedule word for AES-256 decryption and running a one-time random
AES-ECB priming operation in sa_ul_probe() before registering algorithms.

> diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
> index 484c1c7228817..2a68874aa424e 100644
> --- a/drivers/crypto/sa2ul.c
> +++ b/drivers/crypto/sa2ul.c

[ ... ]

> @@ -416,6 +430,24 @@ static inline int sa_aes_inv_key(u8 *inv_key, const =
u8 *key, u16 key_sz)
>  		ctx.key_enc[53] =3D ctx.key_enc[52] ^ ctx.key_enc[47];
>  	}
> =20
> +	/*
> +	 * SA3UL CM hardware variant needs an extra round 15 for AES-256.
> +	 * ctx.key_enc[] only holds 60 words (rounds 0-14), so round 15 is
> +	 * computed into a local array.
> +	 */
> +	if (key_sz =3D=3D AES_KEYSIZE_256 && aes_cm) {
> +		round15[0] =3D sa_aes_subword(ctx.key_enc[59]) ^ ctx.key_enc[52];
> +		round15[1] =3D round15[0] ^ ctx.key_enc[53];
> +		round15[2] =3D round15[1] ^ ctx.key_enc[54];
> +		round15[3] =3D round15[2] ^ ctx.key_enc[55];
> +
> +		/* Decrypt key =3D round14 || round15 */
> +		memcpy(inv_key, &ctx.key_enc[56], 16);
> +		memcpy(inv_key + 16, round15, 16);

[Severity: Low]
Will raw memcpy() here byte-swap the AES-256 decryption key on big-endian
kernels?

aes_expandkey() decodes key bytes into host-endian u32 words via
get_unaligned_le32(), and round15[] is also host-endian.  Copying them
with raw memcpy() into inv_key writes byte-swapped words on big-endian
hosts and corrupts the programmed key.

Using cpu_to_le32_array() or put_unaligned_le32() would keep the byte
order independent of host endianness.

[ ... ]

> @@ -2511,6 +2655,14 @@ static int sa_ul_probe(struct platform_device *pde=
v)
>  	if (val & ~status)
>  		writel_relaxed(val, saul_base + SA_ENGINE_ENABLE_CONTROL);

[Severity: Low]
Should sa_ul_probe() read back SA_ENGINE_STATUS after this
writel_relaxed() before starting sa_aes_cm_trng_prime()?

On ARM64 Device-nGnRE MMIO, a posted writel_relaxed() to SA3UL is not
ordered at SA3UL against the DMA doorbell write to K3 ringacc/PKTDMA in
k3_ringacc_ring_push_mem().  If the enable write has not landed when PKTDMA
pushes the priming packet, priming can time out and fail probe.

> =20
> +	if (dev_data->aes_cm) {
> +		ret =3D sa_aes_cm_trng_prime(dev_data);
> +		if (ret) {
> +			dev_err_probe(dev, ret, "SA3UL CM TRNG priming failed\n");
> +			goto free_engine;
> +		}
> +	}

[Severity: Medium]
Does SA3UL_CM need system PM callbacks to re-prime after suspend/resume?

The comment above sa_aes_cm_trng_prime() notes that priming is needed after
every power-up or reset, but sa_ul_driver has no .pm sleep callbacks and
sa_aes_cm_trng_prime() only runs in sa_ul_probe().

On K3 SoCs that enter Deep Sleep (where k3-udma tears down and reallocates
channels in udma_pm_ops), SA3UL loses power and resumes without re-running
sa_aes_cm_trng_prime(), leaving side-channel countermeasures inactive and
SA_ENGINE_ENABLE_CONTROL uninitialized if firmware does not restore it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-upstrea=
m-sa2ul-cleanup-v3-0-851e10a43d67@ti.com?part=3D25
