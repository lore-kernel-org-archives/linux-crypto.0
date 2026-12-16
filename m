Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410651;
	b=DWy4K3gxeejMs/leDBmwf8BfM9oMfSEh0jUTUzj68zDVSnk8TZqibYSc/JL3mYFWQ+B2
	 NcOzzEpPksQS1wRw3M7omstPO0QZarENmaKg+n2NqgCu+72YLMdSpyZDbWjmVJeCsJLC0
	 d9cdgoB0BYe6RbOmgRe/6MfiFRPp6f3rfVocHvKDklcDwxht57jCnHuwyD/kZIFUuLLKR
	 p2+abfkGLpfLGr32xf0hVjbNnvVETA7aQfKr2FPQvE0qS2XJCP3STR9mJ2GrO8zS6yABP
	 NE+IhSbhPZEw393EWedKgDP/Serxa4HK8qSfqVb6CwBImOXFHh0sb3/o2gxZBCytDCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WzrpE9tOkqbas1EGTLjlxjZZR8wdGJgKZk5rC7G8lDM=;
	b=SSW53ZuD0l931jgiZ2RvsRj3UOQQ92lF57c95W4w75pRHoTgwoyyBINzbmxUPKTdc2nv
	 ETkrMTDtzy4/lm6Y3QL77oi2lOxYCCD/Hde2ZU6UN/Lf903LgayJeF4WuBYgmdUPs9WMU
	 l6wDBC49LIY5ULaF8eL2ecuPoRg2e0sRSBgrw57xog4+zEHSFSFxNC2M5tjj2TpZn+ucN
	 sWAMxN1EoQX1tHVap4JuTGJqLt6NfffroyTQsk5DQFwalJDAAAU3k4/GRkcXuG/PTwvgP
	 UJ6017UnYvwbMD3XhfIEZAm7Lh3E4qQ1RlW0p3Pw4UdKklzYLOdqmTdUyPWTKO6A/6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YK+/viRZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9148E606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 08:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YK+/viRZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76DC41F00936;
	Wed, 16 Dec 2026 08:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410651;
	bh=WzrpE9tOkqbas1EGTLjlxjZZR8wdGJgKZk5rC7G8lDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YK+/viRZDLkAZ9873vM6g+h5wv5AFXxiOU8eop6IARMb4nFJJ7P9ZOIkzO1O6ItsT
	 dpb1BS1c1QGcOw3s0aVTNU+CQu99yFILs6kSiVwhBPl6Hh7s4pxdEm0VVUDDeMZqKx
	 Xa+uIOM+I2DP4NzBD84IBIcQKInIl3AHJxe+n4ACwdIc4t4j9sUwldxwmDsGBHeQsC
	 X1uqe0Su6SKTk04qsHUHJeRT/2pV0Uws3XOUH2F/zxVIK5OeKktZ5WjKuBE5OwICa7
	 aBJbbgCRDzHQwSYkwPzsZ++y9CZXEdSqJuoVINNFiStdehtcjse1MMRyuEW1eubJNg
	 ojVEWUwD5BbTA==
Message-ID: <sashiko-outbox-272556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] firmware: stratix10-svc: add FCS random-number
 command for Agilex 5
Reply-To: sashiko-reviews@lists.linux.dev
To: hang.suan.wang@altera.com, "Dinh Nguyen" <dinguyen@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Sean
 Rhodes" <sean@starlabs.systems>, "Suzuki K Poulose" <suzuki.poulose@arm.com>, "Tzung-Bi
 Shih" <tzungbi@kernel.org>, "Jonathan Cameron" <jonathan.cameron@oss.qualcomm.com>, "Steven
 Price" <steven.price@arm.com>, "Kiryl Shutsemau" <kas@kernel.org>, "Aneesh
 Kumar K . V" <aneesh.kumar@kernel.org>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Olivia
 Mackall" <olivia@selenic.com>, linux-crypto@vger.kernel.org, muhammad.nazim.amirul.nazle.asmade@altera.com, tze.yee.ng@altera.com, chee.nouk.phoon@altera.com, genevieve.chan@altera.com, adrian.ho.yin.ng@altera.com
In-Reply-To: <20261216083254.417890-2-hang.suan.wang@altera.com>
References: <20261216083254.417890-1-hang.suan.wang@altera.com>
 <20261216083254.417890-2-hang.suan.wang@altera.com>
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
Date: Wed, 16 Dec 2026 08:44:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] firmware: stratix10-svc: unchecked 0 from svc_va_to_pa() in
  RNG async send
--

commit 04c78116f8dd3f5d60ff6fc926a9956895095a02
Author: Hang Suan Wang <hang.suan.wang@altera.com>

firmware: stratix10-svc: add FCS random-number command for Agilex 5

This commit adds the COMMAND_FCS_RANDOM_NUMBER_GEN_EXT client command
and INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT SMC function ID to support
asynchronous FCS random number generation on Agilex 5.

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

[Severity: Medium]
Should args.a4 be checked for 0 after calling svc_va_to_pa()?

On Agilex 5 (where ctrl->use_dma_mem is set), svc_va_to_pa() returns 0
if the buffer resolves to a physical address above U32_MAX, which can
happen when CMA is unavailable or exhausted and iommu_dma_alloc_pages()
falls back to alloc_pages_exact_nid().

Without a check, stratix10_svc_async_send() submits the SMC with
destination physical address 0 instead of unwinding via deallocate_id
and returning an error, risking low-memory corruption if firmware
accepts address 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216083254.4178=
90-1-hang.suan.wang@altera.com?part=3D1
