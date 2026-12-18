Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622313;
	b=qc9upBLkEZ+hG/nw+kSK9HGEFMdMJbCcvY421zV6dBuhktlPuYz9dMGmBwLxPZwZN5rQ
	 dqbNmPKtG72BoDJwjyczd19KtCcli9lJPL4jRqsx0+Mx2RWETD8uv+S9nFMVWu+RqII2t
	 Z+I8tQBW1mx2SEPoeP1gNE/eZaZL37iRIuDwSkXGnow8CfblhGzi3BBZVxE+aIVwVM1x+
	 l0eg+nLtrUQx5QBMlLtCI3tnw27fARqRO4I2ujZm8CySJoY+Y0hzhnUh//Sln3Ik9mwiW
	 qoDTzZRv30Kh5ccWE6DjO9CAs02ut/SnkNLyRUzJyOL/usprNXlkesEATMKRaBAp9Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622313;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=efibTmYdvK+JIaufkNLoUmsil0Dnq0ewnm7sUEa6ElI=;
	b=cDYXG/K6kYrvR51kCPJfN8JDe5DYMp1CacqYjpVkxUxy3wEC9kwygZltCn4BthWWfTP4
	 FylRpJ+YivVaYy1ThnbRK8Bt0vf2JZqtfkMTUHDJ+mGEBa9aDuX8F27Z2XufvNS+1pizs
	 ZnFGkJbXCB+aZvp1DylpSk51DMXB4f245ZqddwtUpPIFJk05hAS/Sqkqmcqldw29P35pK
	 vWsclYYGfOxc4hHaPgv7Cp921jyWu22SACToHRhQrfxgnkCZwubCI214HuiJ3WQfoNcXR
	 lXrB+ZBGCeL+4giHNgLDlhMTuXNejz6QdoGUvXLJM9BsCKH/GXoG0xBkfrMvrxt/ygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHkAgLWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08856606C684
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 19:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHkAgLWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED57E1F000DA;
	Fri, 18 Dec 2026 19:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622312;
	bh=efibTmYdvK+JIaufkNLoUmsil0Dnq0ewnm7sUEa6ElI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SHkAgLWPwNvz5H1tQHXQlXeM2iJz1DJxq0n7BCdAlRNX6ELlfeOdzRym5FTvfNfa5
	 xTEaQ9wuvEkziUs66J3n0zkfABhb+sSaPLTWnNzq6DJuP6myPH7Kkm24o5aEEcquX1
	 idDtaRb1CfzNh5ND99h/2SyOu1ridxDtyVl7wWLtBgHSnFTrcIMAOw/msUHOc37ev+
	 Zmj+LwIbEX3vujitQgG2EHdyQOVVhYmBXe4efF/o7+2UGHooKJ5w1CIISrbBIeusqQ
	 sXzlJejvCkhraKtN8XVRqp6xdmvG60XXeeaG8Hu9YUXTZQzzLwVzX6y9sDROijUUHd
	 yOGnrjqIqQr6A==
Message-ID: <sashiko-outbox-278522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] hwrng: socfpga-fcs - Add FCS random number
 generator driver
Reply-To: sashiko-reviews@lists.linux.dev
To: hang.suan.wang@altera.com, "Dinh Nguyen" <dinguyen@kernel.org>, "Olivia
 Mackall" <olivia@selenic.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Eric
 Biggers" <ebiggers@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Wolfram
 Sang" <wsa+renesas@sang-engineering.com>, "Frank Li" <Frank.Li@nxp.com>, "Jean-Michel
 Hautbois" <jeanmichel.hautbois@yoseli.org>, linux-crypto@vger.kernel.org
Cc: muhammad.nazim.amirul.nazle.asmade@altera.com, tze.yee.ng@altera.com, chee.nouk.phoon@altera.com, genevieve.chan@altera.com, adrian.ho.yin.ng@altera.com
In-Reply-To: <20261218191550.4181604-3-hang.suan.wang@altera.com>
References: <20261218191550.4181604-1-hang.suan.wang@altera.com>
 <20261218191550.4181604-3-hang.suan.wang@altera.com>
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
Date: Fri, 18 Dec 2026 19:31:51 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] hwrng: socfpga-fcs: missing 12-byte response header headroom
  in dst_len
- [Medium] firmware: stratix10-svc: unchecked 0 return from
  svc_va_to_pa()
- [Low] firmware: socfpga-fcs: RNG output buffer freed without
  memzero_explicit()
- [Low] firmware: socfpga-fcs: missing linux/export.h for
  EXPORT_SYMBOL_GPL()
--

commit 9c3c1e5de317739dc9ecd6ffc37ac6c1385d7427
Author: Hang Suan Wang <hang.suan.wang@altera.com>

hwrng: socfpga-fcs - Add FCS random number generator driver

This commit adds a hw_random front-end driver for the Altera SoCFPGA FCS
random-number service, spawned as a child platform device of the FCS
driver.  It also adds FCS_DEV_RANDOM_NUMBER_GEN_EXT and managed session
handling to the FCS core engine, and switches SDM context ID allocation to
an atomic counter.

> diff --git a/drivers/char/hw_random/socfpga-fcs-rng.c b/drivers/char/hw_r=
andom/socfpga-fcs-rng.c
> new file mode 100644
> index 0000000000000..183cf38ba4409
> --- /dev/null
> +++ b/drivers/char/hw_random/socfpga-fcs-rng.c
> @@ -0,0 +1,116 @@

[ ... ]

> +	/* ATF requires a non-zero, 4-byte aligned request size. */
> +	len =3D min_t(size_t, max, FCS_RANDOM_EXT_MAX_BYTES) & ~3UL;
> +	if (!len)
> +		return -EINVAL;
> +
> +	params.dst =3D buf;
> +	params.dst_len =3D len;
> +
> +	ret =3D socfpga_fcs_random_gen(frng->fcs, &params, wait);
> +	if (ret)
> +		return ret;
> +
> +	if (params.status || params.dst_len <=3D FCS_AGILEX_RNG_RESP_HDR_SIZE)
> +		return -EIO;

[Severity: Medium]
Does params.dst_len leave room for the 12-byte SDM response header?

fcs_engine_step_locked() uses params->dst_len for both the d_buf allocation
size (out_cap) and the response bounds check (priv->resp > out_cap), while
fcs_svc_send_request() passes the same value in msg->payload_length (SMC
register a5).  Under the ABI documented in
include/linux/firmware/intel/stratix10-smc.h for
INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT, a5 is the requested random-data
size (up to 4080 bytes).  If firmware returns len + 12 bytes, d_buf has no
headroom for the header -- overflowing adjacent gen_pool allocations on
8-byte-aligned sizes when not using DMA memory -- and
fcs_engine_step_locked() fails every read with -EIO.

Even if ATF treats a5 as the total buffer capacity including the header,
the if (!len) check still allows 4-, 8-, and 12-byte requests that cannot
fit any random bytes after the 12-byte header, and the stratix10-smc.h
documentation would need to match.

> diff --git a/drivers/firmware/socfpga-fcs-core.c b/drivers/firmware/socfp=
ga-fcs-core.c
> index 365cafb465459..fa78d58be68b3 100644
> --- a/drivers/firmware/socfpga-fcs-core.c
> +++ b/drivers/firmware/socfpga-fcs-core.c
> @@ -3,10 +3,10 @@
>   * Copyright (C) 2026 Altera Corporation
>   */
> =20
> +#include <linux/atomic.h>
>  #include <linux/delay.h>
>  #include <linux/err.h>
>  #include <linux/lockdep.h>
> -#include <linux/random.h>
>  #include <linux/slab.h>
>  #include <linux/unaligned.h>
>  #include <linux/firmware/intel/socfpga-fcs.h>

[Severity: Low]
This patch adds the first EXPORT_SYMBOL_GPL() calls in this file
(socfpga_fcs_random_gen, socfpga_fcs_get, and socfpga_fcs_put), but
linux/export.h is not included directly, which triggers a W=3D2 warning from
scripts/misc-check.

[ ... ]

> @@ -238,6 +260,22 @@ static int fcs_svc_send_request(struct socfpga_fcs_p=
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
> +
>  	default:

[Severity: Medium]
Can COMMAND_FCS_RANDOM_NUMBER_GEN_EXT submit an SMC with destination
physical address 0 when svc_va_to_pa() fails?

This patch is the first caller of COMMAND_FCS_RANDOM_NUMBER_GEN_EXT, added
in commit "firmware: stratix10-svc: add FCS random-number command for
Agilex 5".  In drivers/firmware/stratix10-svc.c, svc_va_to_pa() returns 0
if iommu_iova_to_phys() fails or resolves above U32_MAX, but
stratix10_svc_async_send() does not check for 0 before submitting the SMC:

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

On Agilex 5 with more than 4 GiB of RAM, if a DMA allocation resolves above
4 GiB or IOMMU translation fails, firmware is handed physical address 0 as
the output buffer instead of aborting via goto deallocate_id.

[ ... ]

> @@ -327,18 +349,6 @@ static int fcs_engine_step_locked(struct socfpga_fcs=
_priv *priv,
>  	if (!params->context_id)
>  		return -EINVAL;
> =20
> -	/*
> -	 * Copy-out below treats the firmware response value as a byte
> -	 * count, which is only defined for SDOS. Reject
> -	 * an output buffer for any other command instead of silently
> -	 * misinterpreting that value.
> -	 */
> -	if (params->dst && command !=3D FCS_DEV_SDOS_DATA_EXT) {
> -		dev_err(priv->client.dev,
> -			"copy-out not supported for command %d\n", command);
> -		return -EINVAL;
> -	}
> -
>  	params->status =3D 0;
>  	params->status_valid =3D false;

[Severity: Low]
Should fcs_engine_step_locked() wipe d_buf with memzero_explicit() before
freeing it?

Now that FCS_DEV_RANDOM_NUMBER_GEN_EXT uses this path, d_buf holds raw
hardware RNG output used to seed the kernel CSPRNG.  On exit,
stratix10_svc_free_memory() returns the buffer to DMA/CMA or gen_pool
without zeroing it, leaving the entropy resident in freed memory until
reallocated and overwritten.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218191550.4181=
604-1-hang.suan.wang@altera.com?part=3D2
