Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621883;
	b=HCVgySP83cB1Wd9mXbgicaedK157WMh3dvaZIqRWqw3c+Jxp/xfG7jfZwulMZtUiaCsl
	 tZnDMP+SqI9fOZuGOic8O86Tvo6U3tUHGDrOeHCMPXJDqGJe7BwcL6gCy87QRo0AyziM8
	 quOafugs61QaJF0AZjneVe6aNt2WHkqU7uU+KYbCntmr7SxSuleyhGI7E9GXBbLX+rTst
	 GMdNSiIMFXEF2/e5gQLShfyVb6D4vFVxXlNRpcMLz11wDNtqMX79TVvnhws1IWGqQzz90
	 rzblW+AzttxyC3vEecvg5+0V1UMbxOHFnIWS5LqIeSuWNGzIDN3JMMeqG5C9suTjYJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NkB7DFb7kmr60YnX08bAeXcNh64RmgLf6OY2z/f8AI8=;
	b=NDveWg+B1DFrNzE9eabAUDKSJLaNkJsxJ9yyU0aJAEv8jss9mMumGGU1KgfYWnlIiRRz
	 rQ0zYuJpiM5e+cAEnbxMaem80/v9kLie2opgkhWDmm40qle6L2OG5hMJqmrrhHS1Zf1bj
	 Ymt9HdAhM1t3ujjo8aQzAtmVygHCAEsaHkSXGfciKS6z0SwVuC1ATJYPoFRjDvp+fycz0
	 9t1SpRwvfRjKO+tjCC9Z0Ie/Vn9HNO2cjo+cutbxMNS/K1wEFeFX5TTnsTb7njqzyfWuH
	 rOWQYCct/kg5A7wGZ2acglrXnb1qNTYduywkKaUD0bxrUAqO0Xz35f7mMQVtbBBBgzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QW+MV5+J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA95607286A
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 19:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QW+MV5+J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E371F000DB;
	Fri, 18 Dec 2026 19:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621883;
	bh=NkB7DFb7kmr60YnX08bAeXcNh64RmgLf6OY2z/f8AI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QW+MV5+JeRmt8iVAFqWGxfk6x+xBb3t5LmrFuyCqj4AWV/UcpYSO+AXD2ITINTfFq
	 U0L6nhyQvRKNqvefxagtqAv8j9MwkHd3sArrKry8d4wRGq3xB7WmMlhmmqDRZJYqnv
	 ujCDONWPqdNEpil0H5zbyBtmuBZG9MIPeKrcRC6eovYO3nAIm5WOOxCkFYrhS5b0ty
	 112QTeJsHNDF0/d7suFRHLCHrNCb9IvnR4OCIqn8pz4tpxxjN8rEYFvQpnmKkYJ9ti
	 TNpTWE4Jte8kvDTuzKlUYqHk1NkPITzOeT+8WN5P11DGeSxZ1ha/JTu/s4LEgaiK9b
	 Ot8j0JMAKNVMg==
Message-ID: <sashiko-outbox-278507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] firmware: stratix10-svc: add FCS random-number
 command for Agilex 5
Reply-To: sashiko-reviews@lists.linux.dev
To: hang.suan.wang@altera.com, "Dinh Nguyen" <dinguyen@kernel.org>, "Olivia
 Mackall" <olivia@selenic.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Eric
 Biggers" <ebiggers@kernel.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Wolfram
 Sang" <wsa+renesas@sang-engineering.com>, "Frank Li" <Frank.Li@nxp.com>, "Jean-Michel
 Hautbois" <jeanmichel.hautbois@yoseli.org>, linux-crypto@vger.kernel.org
Cc: muhammad.nazim.amirul.nazle.asmade@altera.com, tze.yee.ng@altera.com, chee.nouk.phoon@altera.com, genevieve.chan@altera.com, adrian.ho.yin.ng@altera.com
In-Reply-To: <20261218191550.4181604-2-hang.suan.wang@altera.com>
References: <20261218191550.4181604-1-hang.suan.wang@altera.com>
 <20261218191550.4181604-2-hang.suan.wang@altera.com>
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
Date: Fri, 18 Dec 2026 19:24:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] firmware: stratix10-svc: unchecked svc_va_to_pa() in RNG_EXT
  async send
--

commit d985c3d4c7b19a5709bc33b48da7359fb8966398
Author: Hang Suan Wang <hang.suan.wang@altera.com>

firmware: stratix10-svc: add FCS random-number command for Agilex 5

This commit adds the COMMAND_FCS_RANDOM_NUMBER_GEN_EXT asynchronous
command and its INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT SMC definition
for Agilex 5 FCS random-number generation.

> diff --git a/drivers/firmware/stratix10-svc.c b/drivers/firmware/stratix1=
0-svc.c
> index 74127cd9384b8..966f0e81eb1f4 100644
> --- a/drivers/firmware/stratix10-svc.c
> +++ b/drivers/firmware/stratix10-svc.c
> @@ -1661,6 +1661,13 @@ int stratix10_svc_async_send(struct stratix10_svc_=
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
Should stratix10_svc_async_send() check for a 0 return from svc_va_to_pa()
before invoking the SMC?

When CMA is unavailable or exhausted on Agilex 5 systems with over 2 GiB
of memory, stratix10_svc_allocate_memory() can get backing pages above 32
bits from iommu_dma_alloc_pages() -> alloc_pages_exact_nid(), causing
svc_va_to_pa() to reject the address as unreachable by the SDM and return 0.

Without an error check, actrl->invoke_fn() is called with args.a4 set to 0
and a non-zero length in args.a5.  On Agilex 5, physical address 0 maps to
live On-Chip SRAM (ocram), so firmware can overwrite SRAM unless it
explicitly rejects address 0.

Checking !args.a4 and jumping to deallocate_id with -EINVAL would avoid
dispatching the SMC with address 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218191550.4181=
604-1-hang.suan.wang@altera.com?part=3D1
