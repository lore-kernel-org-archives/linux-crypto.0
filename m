Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879173;
	b=2ldzzQZu/JjZ8y8+DcL+qI7n2LsHE/oOqAAdCN6A9IQdWcAtxBge8EjLnjd418iB4t+j
	 URhoi8xjmSWLYgCEYruhQwUBie9gDsk47JQqeDtjrQy9sOR//lOm6uMrPgi8g+xBSnnfR
	 1HQprx/aFjRD0e+n3wvYsc5hiYdXEaf7HtQFCz4MHUbj2WI4U9kwJzzjgPAZc3zBb9DnK
	 0Wp3zBB9ZC+Yc3lVoHAZ7R1G6m9WjW24N1ul1hqccRh4qc6PmojWZAFepfh0HC1QF31up
	 FZDmfblDAKUUCguulJKh/ypiELIfQjAHTVSqjAJppQcGZ75GcZqRtolW37MnkGZIB5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fuzMfGoWSGzRWqqb88+6CveKDsQwPf+R8RhkF/P+DLI=;
	b=DLFBKu8bZuVqykN7tdWIbdsagzChYvhNZ8uTLjcr8am+pgTzNe4LL9VyUobfrw8MvUhA
	 t94wb59lFKt0hSep1Lu0gXrz75gIbORpsmK1xuYhqXUcTQUw40w0yTjfZDHB86PYtw5uq
	 pWGVNWg0g9b4rycLaLAuX4U8/TctHa27bpJ1vddXyoQtqOnvQqWgjbaZdhB14DuOGd5Xf
	 uKccl3/3DqWzq6UMvJtR5b4Mf8GRP6LddAS0ELf6q79Jbifoy8EzD3eGNI4jnmtuS2JsC
	 i4vJpJx83wggFLgyfIr1rzSppT2U6tcGm6U4Bleun4g7SSX/wYhA8N4kqIi7RBCyywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6Ugvvdo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86381606A327
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 05:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6Ugvvdo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2D81F00936;
	Thu, 10 Dec 2026 05:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796879173;
	bh=fuzMfGoWSGzRWqqb88+6CveKDsQwPf+R8RhkF/P+DLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j6UgvvdoVD9Lj8TaieL/8p0QdsGRrWSP79zIHPEcYi+GFFhXYImddOM7/060NkzYH
	 jLSEk2IgnTBz9M10rdkL5AS3Zmiwc7JfHJeb7DNO0z1jwJ5fzDTIf0Caj6/BqsKMf9
	 TmvTiHXw5Bo1egCepWQB3MtJjE7CU+UaPfNvdMm/eJKRWydbBkeih/e1w/jMABAA0g
	 QYWDU7gZn4iItVPXmhHJZSisD0VDLvW9EudVlI1hOWUuL/NP1Hyxzm7Db+Le6YM+Al
	 g5Q46rUhsYgFBS4pvfzJwfoAAbJeUOg6ntDzCe2IYYcBOhsxnqLg6wuvZkixPVO5si
	 fRIXhEue7eEew==
Message-ID: <sashiko-outbox-260222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] hwrng: socfpga-fcs - Add FCS random number
 generator driver
Reply-To: sashiko-reviews@lists.linux.dev
To: hang.suan.wang@altera.com, "Dinh Nguyen" <dinguyen@kernel.org>, "Olivia
 Mackall" <olivia@selenic.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Eric
 Biggers" <ebiggers@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Wolfram
 Sang" <wsa+renesas@sang-engineering.com>, "Frank Li" <Frank.Li@nxp.com>, "Jean-Michel
 Hautbois" <jeanmichel.hautbois@yoseli.org>, linux-crypto@vger.kernel.org
Cc: muhammad.nazim.amirul.nazle.asmade@altera.com, tze.yee.ng@altera.com, chee.nouk.phoon@altera.com, genevieve.chan@altera.com, adrian.ho.yin.ng@altera.com
In-Reply-To: <20261210044711.21178-3-hang.suan.wang@altera.com>
References: <20261210044711.21178-1-hang.suan.wang@altera.com>
 <20261210044711.21178-3-hang.suan.wang@altera.com>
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
Date: Thu, 10 Dec 2026 05:06:12 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] hwrng: socfpga-fcs: unset quality preempts working HWRNGs
  while failing
- [Medium] hwrng: socfpga-fcs: missing 12-byte response header headroom
  in dst_len
- [Medium] firmware: stratix10-svc: unchecked 0 return from
  svc_va_to_pa()
- [Low] firmware: socfpga-fcs: missing linux/export.h for
  EXPORT_SYMBOL_GPL()
--

commit 181eed9fe5087e22b9f49a37e2e1afa3e5819244
Author: Hang Suan Wang <hang.suan.wang@altera.com>

hwrng: socfpga-fcs - Add FCS random number generator driver

This commit adds a hw_random front-end driver for the Altera SoCFPGA FCS
random number service, wiring COMMAND_FCS_RANDOM_NUMBER_GEN_EXT through
the FCS core engine and spawning a child platform device from the parent
FCS driver.

> diff --git a/drivers/char/hw_random/socfpga-fcs-rng.c b/drivers/char/hw_r=
andom/socfpga-fcs-rng.c
> new file mode 100644
> index 0000000000000..17b91b5d63fb1
> --- /dev/null
> +++ b/drivers/char/hw_random/socfpga-fcs-rng.c

[ ... ]

> +	/* ATF requires a non-zero, 4-byte aligned request size. */
> +	len =3D min_t(size_t, max, FCS_RANDOM_EXT_MAX_BYTES) & ~3UL;
> +	if (!len)
> +		return -EINVAL;
> +
> +	params.dst =3D buf;
> +	params.dst_len =3D len;

[ ... ]

> +	if (params.status || params.dst_len <=3D FCS_AGILEX_RNG_RESP_HDR_SIZE)
> +		return -EIO;
> +
> +	if (get_unaligned_le32(buf + FCS_AGILEX_RNG_CONTEXT_ID_OFFSET) !=3D
> +	    params.context_id)
> +		return -EIO;
> +
> +	/* Pass random number data to the caller */
> +	params.dst_len -=3D FCS_AGILEX_RNG_RESP_HDR_SIZE;
> +	memmove(buf, buf + FCS_AGILEX_RNG_RESP_HDR_SIZE, params.dst_len);

[Severity: Medium]
Does params.dst_len leave room for the 12-byte FCS_AGILEX_RNG_RESP_HDR_SIZE
header?

fcs_engine_step_locked() allocates d_buf with out_cap =3D params->dst_len,
passes it as msg->payload_length (SMC a5), and rejects priv->resp > out_cap
with -EIO.  INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT in stratix10-smc.h
documents a5 as the requested random data size (up to 4080 bytes).

If firmware writes 12 + len bytes, d_buf overflows by up to 12 bytes into
adjacent gen_pool memory on non-use_dma_mem platforms (8-byte granularity)
and fcs_engine_step_locked() fails every read with -EIO.

Conversely, if ATF treats a5 as the total buffer size including the 12-byte
header, lengths of 4, 8, or 12 bytes pass the if (!len) check and issue an
SMC that can never return random bytes.

[ ... ]

> +	frng->rng.name =3D "socfpga-fcs-rng";
> +	frng->rng.read =3D socfpga_fcs_rng_read;
> +
> +	return devm_hwrng_register(dev, &frng->rng);

[Severity: Medium]
Can leaving frng->rng.quality unset preempt a working HWRNG while this driv=
er
is unable to produce entropy?

hwrng_register() promotes quality 0 to 1024 and replaces any lower-quality
current_rng automatically.  With no /dev/socfpga-fcs session open, reads fa=
il
with -ENOTCONN, starving the kernel CRNG, breaking /dev/hwrng, and leaving
hwrng_fillfn() waking up every 10 seconds indefinitely.

Keeping a session open from userspace to feed /dev/hwrng is also not a viab=
le
workaround because fcs_open_session_locked() allows only one exclusive SDM
session at a time, blocking /dev/socfpga-fcs SDOS callers with -EBUSY.

> diff --git a/drivers/firmware/socfpga-fcs-core.c b/drivers/firmware/socfp=
ga-fcs-core.c
> index 365cafb465459..b40877d3782d0 100644
> --- a/drivers/firmware/socfpga-fcs-core.c
> +++ b/drivers/firmware/socfpga-fcs-core.c

[ ... ]

> @@ -238,6 +239,22 @@ static int fcs_svc_send_request(struct socfpga_fcs_p=
riv *priv,
>  		msg->command =3D COMMAND_FCS_SDOS_DATA_EXT;
>  		break;
> =20
> +	case FCS_DEV_RANDOM_NUMBER_GEN_EXT:
> +		if (!params) {
> +			ret =3D -EINVAL;
> +			break;
> +		}
> +		dev_dbg(priv->client.dev, "Sending command: COMMAND_FCS_RANDOM_NUMBER_=
GEN_EXT with session_id: 0x%x, context_id: 0x%x, len: 0x%x\n",
> +			priv->session_id, params->context_id,
> +			params->dst_len);
> +		msg->arg[0] =3D priv->session_id;
> +		msg->arg[1] =3D params->context_id;
> +		/* The svc layer passes msg->payload as the destination. */
> +		msg->payload =3D params->dst;
> +		msg->payload_length =3D params->dst_len;
> +		msg->command =3D COMMAND_FCS_RANDOM_NUMBER_GEN_EXT;
> +		break;

[Severity: Medium]
Can this submit COMMAND_FCS_RANDOM_NUMBER_GEN_EXT to EL3 with a zero physic=
al
destination address?

On Agilex 5 (use_dma_mem), svc_va_to_pa() returns 0 when iommu_iova_to_phys=
()
fails or resolves above U32_MAX, but stratix10_svc_async_send() does not
check for 0 before invoking the SMC:

drivers/firmware/stratix10-svc.c:stratix10_svc_async_send() {
	...
	case COMMAND_FCS_RANDOM_NUMBER_GEN_EXT:
		args.a0 =3D INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT;
		args.a2 =3D p_msg->arg[0];
		args.a3 =3D p_msg->arg[1];
		args.a4 =3D svc_va_to_pa(ctrl, p_msg->payload);
		args.a5 =3D p_msg->payload_length;
		break;
	...
}

Instead of failing early via goto deallocate_id, the service layer passes
physical address 0 and a non-zero length to ATF/SDM.  The sibling
COMMAND_FCS_SDOS_DATA_EXT case has the same unchecked svc_va_to_pa() calls.

[ ... ]

> @@ -419,6 +443,7 @@ int socfpga_fcs_core_engine(struct socfpga_fcs_priv *=
priv, const void *owner,
> =20
>  	return ret;
>  }
> +EXPORT_SYMBOL_GPL(socfpga_fcs_core_engine);

[Severity: Low]
Does drivers/firmware/socfpga-fcs-core.c need #include <linux/export.h> for
the new EXPORT_SYMBOL_GPL() calls (here and for socfpga_fcs_get/put)?
scripts/misc-check flags missing <linux/export.h> includes under W=3D2 buil=
ds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210044711.2117=
8-1-hang.suan.wang@altera.com?part=3D2
