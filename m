Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878655;
	b=j1A/ih6gnbIc6zI377YTUazxYjkdO2aHAKsJUpN6GXJOApT2lwiHSCB1pirpmI50/xMa
	 EgY5ldKc5dQwA4UttYf7/uTH6pLReyjVN40L+PeMv+b9HMoa4UjEF4Bk0xmif5D3Xj2cW
	 2mGN68agHPgMEakH65U7P0WczUs0kJksWTfLgwsVc4qtqk0VVHGO7WJ0wKv+4M78Ck8nk
	 ep92fRwTHPk1Qqaw++FEpPQNyMyxay2Jxyg2u4xjZiexSFh40vs3GiAq5p1VmolI+tWRL
	 iQSRwhbsZiafF07nlpvFoYleo44MTKfIiLe7wu/2VTj46kNj5ZAKfCm64x3XKGTu8FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oGFELxsQmPcq2E/j8+yZKMAHdPqYY+GzhxddGqVYijU=;
	b=jqYSZNSDfmHkNLCamZ2pTdSVWImn5KVwNA+7RqRFf3AfbdHExZ+OR+y+23Vw6rllXjtG
	 /HhHwOyBVEEjDR7anxBgz8CLHNvqnN3pHWg3TBPwGIVqDVhJXE+2c9rO0eVkIIkiAoS96
	 wrtVcrdJ9ZwZrSJd/z4VaBj6OOeTyhIqJ7w+QxWQZwyMc6DJvx1kNDcB6HmkvVzOm4Oow
	 CoNqazOaWskzv3alyKD6nBeghwqbUqaC+v60ZKzFR4twCXicEktoAeVY9DkBO58Y9RC/g
	 yGzrxQJcVfj3Yda89oSehbO7XbXiCyfLRaQo3gPlYPbBDYT5KVhd6FLGFQYWToeb1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoxKGEVe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED06D606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 04:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoxKGEVe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF66A1F00936;
	Thu, 10 Dec 2026 04:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796878654;
	bh=oGFELxsQmPcq2E/j8+yZKMAHdPqYY+GzhxddGqVYijU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WoxKGEVe4rJdIjUkB1JO/EQnHcgTfuooD1b0MjxZTKQ3mrEJGRiG/rt0786LdhW0K
	 OE8VONJ4hYUbHG7EGRXxcQghsrKSWQH/7xFXa7KlKAPX4pgNSVPjmOyQau6sWJEeY1
	 BOybrHOcl/Ay4McLrfI4IMqkhThi0Ya+1AIkdm+tYX85/VkzXC1NrUQTkZObd2qMcr
	 iYZl+vZBIwGu5pFFnNjDCBVQDbG0P4ZAbCJN0u81WhoJWF+4zQJhK3BbSibCoTZUZD
	 Q5F3OxT5Q7hEDCRRo4T/wW6Jpe7x/4VMITKrBFk5uZCLJ/StZle3fu4a9XvwVa+WUP
	 FSuBI4U0dtZcQ==
Message-ID: <sashiko-outbox-260212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] firmware: stratix10-svc: add FCS random-number
 command for Agilex 5
Reply-To: sashiko-reviews@lists.linux.dev
To: hang.suan.wang@altera.com, "Dinh Nguyen" <dinguyen@kernel.org>, "Olivia
 Mackall" <olivia@selenic.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Eric
 Biggers" <ebiggers@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Wolfram
 Sang" <wsa+renesas@sang-engineering.com>, "Frank Li" <Frank.Li@nxp.com>, "Jean-Michel
 Hautbois" <jeanmichel.hautbois@yoseli.org>, linux-crypto@vger.kernel.org
Cc: muhammad.nazim.amirul.nazle.asmade@altera.com, tze.yee.ng@altera.com, chee.nouk.phoon@altera.com, genevieve.chan@altera.com, adrian.ho.yin.ng@altera.com
In-Reply-To: <20261210044711.21178-2-hang.suan.wang@altera.com>
References: <20261210044711.21178-1-hang.suan.wang@altera.com>
 <20261210044711.21178-2-hang.suan.wang@altera.com>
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
Date: Thu, 10 Dec 2026 04:57:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] firmware: stratix10-svc: unchecked svc_va_to_pa() for RNG_EXT
  async send
- [Low] firmware: stratix10-smc: unused
  INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT macro
--

commit dd9da37293eeae225011dfceea63af3f88b60499
Author: Hang Suan Wang <hang.suan.wang@altera.com>

firmware: stratix10-svc: add FCS random-number command for Agilex 5

This commit adds the COMMAND_FCS_RANDOM_NUMBER_GEN_EXT asynchronous
command and its SIP SMC function IDs to the Stratix 10 service layer so
in-kernel FCS clients can request random data on Agilex 5.

> diff --git a/drivers/firmware/stratix10-svc.c b/drivers/firmware/stratix1=
0-svc.c
> index 386673bc093fe..d6d1cf19d5a56 100644
> --- a/drivers/firmware/stratix10-svc.c
> +++ b/drivers/firmware/stratix10-svc.c
> @@ -1643,6 +1643,13 @@ int stratix10_svc_async_send(struct stratix10_svc_=
chan *chan, void *msg,
>  		args.a0 =3D INTEL_SIP_SMC_ASYNC_FCS_CLOSE_CS_SESSION;
>  		args.a2 =3D p_msg->arg[0];
>  		break;
> +	case COMMAND_FCS_RANDOM_NUMBER_GEN_EXT:
> +		args.a0 =3D INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT;
> +		args.a2 =3D p_msg->arg[0];
> +		args.a3 =3D p_msg->arg[1];
> +		args.a4 =3D svc_va_to_pa(ctrl, p_msg->payload);
> +		args.a5 =3D p_msg->payload_length;
> +		break;
>  	case COMMAND_FCS_SDOS_DATA_EXT:
>  		args.a0 =3D INTEL_SIP_SMC_ASYNC_FCS_CRYPTION_EXT;
>  		args.a2 =3D p_msg->arg[0];

[Severity: Medium]
Should args.a4 be checked for 0 before invoking the SMC?

On Agilex 5, stratix10_svc_allocate_memory() uses dma_alloc_attrs() with
DMA_ATTR_FORCE_CONTIGUOUS, which can fall back to alloc_pages_exact_nid()
in iommu_dma_alloc_pages() when CMA is unavailable and return pages above
U32_MAX.  svc_va_to_pa() catches that and returns 0.

Without a check, stratix10_svc_async_send() invokes the SMC with address 0
and a non-zero length in args.a5, bypassing the 32-bit SDM reachability
guard and risking EL3 writing random bytes to physical address 0.  Jumping
to deallocate_id with an error when !args.a4 avoids sending the bogus SMC.

[ ... ]

> diff --git a/include/linux/firmware/intel/stratix10-smc.h b/include/linux=
/firmware/intel/stratix10-smc.h
> index fb01116c1cb92..601f14bc8e298 100644
> --- a/include/linux/firmware/intel/stratix10-smc.h
> +++ b/include/linux/firmware/intel/stratix10-smc.h
> @@ -669,6 +669,52 @@ INTEL_SIP_SMC_FAST_CALL_VAL(INTEL_SIP_SMC_FUNCID_FPG=
A_CONFIG_COMPLETED_WRITE)
>  #define INTEL_SIP_SMC_FCS_GET_PROVISION_DATA \
>  	INTEL_SIP_SMC_STD_CALL_VAL(INTEL_SIP_SMC_FUNCID_FCS_GET_PROVISION_DATA)
> =20
> +/**
> + * Request INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT
> + *
> + * Call used to query the random number generated by the firmware.
> + * The maximum random number is 4080 bytes.
> + *
> + * Call register usage:
> + * a0 INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT
> + * a1 session ID
> + * a2 context ID
> + * a3 size of the requested random data
> + * a4-a7 not used
> + *
> + * Return status:
> + * a0 INTEL_SIP_SMC_STATUS_OK, INTEL_SIP_SMC_STATUS_NOT_SUPPORTED or
> + *    INTEL_SIP_SMC_STATUS_ERROR
> + * a1-a3 not used
> + */
> +#define INTEL_SIP_SMC_FUNCID_FCS_RANDOM_NUMBER_EXT 143
> +#define INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT \
> +	INTEL_SIP_SMC_STD_CALL_VAL(INTEL_SIP_SMC_FUNCID_FCS_RANDOM_NUMBER_EXT)

[Severity: Low]
Are INTEL_SIP_SMC_FUNCID_FCS_RANDOM_NUMBER_EXT and
INTEL_SIP_SMC_FCS_RANDOM_NUMBER_EXT needed?

COMMAND_FCS_RANDOM_NUMBER_GEN_EXT only dispatches
INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT, leaving these synchronous
macros unused in the tree.

The comment block also references INTEL_SIP_SMC_STATUS_NOT_SUPPORTED,
which is not defined in stratix10-smc.h, and omits how the generated
random bytes are returned to the caller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210044711.2117=
8-1-hang.suan.wang@altera.com?part=3D1
