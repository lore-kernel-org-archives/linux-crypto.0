Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410726;
	b=iTfQMXYis0nuohZQ/12LGE//et2K7pOqGDT2u6i9VHuGrBo+loOwHz74wh/qwyAt5XZ3
	 RaPJigIjb17XVdWwccej2wQNF5JZoZeAS7720Vh48SNWYD1gPpFC18rYC5IzV7C+bCgTC
	 lRBBCfJ67RK4pEx2qmQeADYwIH1/Q68bJU96E5XTO9HATbbgklXO1fhE60fHtPrcvxZEU
	 CZYgCjJ2amSUkB/pDfXU0R3pUxO23T21eZ8Uhs+koh4RzZ0CU7p7hFrDVC6c8cG8l5EOr
	 YQe7SWWmAe+XJ9x5dgqqdYg8XVvTEQpGE7YhsqWpGg+YBltQ0YjFszmcMOUQOacicyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S3R50A2976D0M/bWLXZAtP7amshkSwcMp4ffGvTfF78=;
	b=ieirQ4BYpVOXu4UNHdwDp9/Q8qBoHoQDibjoZV1Uwqsy/VeG9P+gfXku1Fpel3pMGLuM
	 4swtX4mxESnIiARXyovbBfShQuhz3aNIbqQER0CgFX2vlnEolIncVKbgvprZV6zzbr3YM
	 uCmeSP/Vkho8iA7AZrULiRsXRlvM93aIeY6Ear9ucc3r4oFYoqbY093d6b+klmJanHEKE
	 npSD0ozRYV3q0YBbdyRlpoxQiYPPP3R97fEGm6GC/N3exF7gEMFJWpZ6YfCSxeGvRdDeS
	 uFGUw2oR+RBjEbo2VMXAVDAhDXLODvTjISglm3Kn6cgMGAQCVLAKQUwE7e8viLQ+rIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE8H0bZ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A67606A32E
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 08:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE8H0bZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2191F00936;
	Wed, 16 Dec 2026 08:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410726;
	bh=S3R50A2976D0M/bWLXZAtP7amshkSwcMp4ffGvTfF78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jE8H0bZ4QWFrE5Jxy+iUkbBwte+qx6GKY+kHJrGk6C4zVmRWh19GpuckTV83Hjbui
	 5XxwrPkltEXudBLFcpjpTzdbNCwdkgCJ6uAKYvz6CQ7KP58+WNN9geMfck8ya0rGV4
	 VD7kjy+ge1Xnu/7+uFuKP375tIM9V2bKsnhqygdY4iHRziT258IYQynjmG5OBOf8h4
	 TF+KFlJIg/39redpFCkr/6JqLb5Prk3gSvNgAYbCfy3kIXImmxpfHaIUP0IUcUHg3K
	 Ee0mzKdRWLiGRHhK2ij8vhvXOE3pTp+ZI9BehEcz+WVTFnLgzLe5itnrlzkqaenMZx
	 DGRD0pjRw0kFw==
Message-ID: <sashiko-outbox-272557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] firmware: socfpga-fcs: add FCS_IOC_RANDOM ioctl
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
In-Reply-To: <20261216083254.417890-3-hang.suan.wang@altera.com>
References: <20261216083254.417890-1-hang.suan.wang@altera.com>
 <20261216083254.417890-3-hang.suan.wang@altera.com>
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
Date: Wed, 16 Dec 2026 08:45:25 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] firmware: socfpga-fcs: fcs_random() allows sizes <=3D 12-byte
  header
- [Medium] firmware: stratix10-svc: unchecked zero return from
  svc_va_to_pa()
- [Medium] firmware: socfpga-fcs: asymmetric size UAPI and missing
  min-size check
- [Low] firmware: socfpga-fcs: fcs_random() mutates size before
  error_code EFAULT
- [Low] firmware: socfpga-fcs: d_buf with DRBG output freed without
  zeroing
--

commit 09cf5bfc6469b4de270ed87264acd951d44c26f7
Author: Hang Suan Wang <hang.suan.wang@altera.com>

firmware: socfpga-fcs: add FCS_IOC_RANDOM ioctl

This commit adds the FCS_IOC_RANDOM ioctl to /dev/socfpga-fcs to read
random bytes from the SDM SP 800-90A DRBG over the existing crypto
session.

> diff --git a/drivers/firmware/socfpga-fcs-core.c b/drivers/firmware/socfp=
ga-fcs-core.c
> index 365cafb465459..56c08df528b68 100644
> --- a/drivers/firmware/socfpga-fcs-core.c
> +++ b/drivers/firmware/socfpga-fcs-core.c
> @@ -238,6 +238,21 @@ static int fcs_svc_send_request(struct socfpga_fcs_p=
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
> +			priv->session_id, params->context_id, params->dst_len);
> +		msg->arg[0] =3D priv->session_id;
> +		msg->arg[1] =3D params->context_id;
> +		/* stratix10-svc sends msg->payload as the SDM destination. */
> +		msg->payload =3D params->dst;
> +		msg->payload_length =3D params->dst_len;
> +		msg->command =3D COMMAND_FCS_RANDOM_NUMBER_GEN_EXT;
> +		break;

[Severity: Medium]
Can COMMAND_FCS_RANDOM_NUMBER_GEN_EXT submit an SMC with a zero physical
destination address when svc_va_to_pa() fails?

In drivers/firmware/stratix10-svc.c:stratix10_svc_async_send():

	case COMMAND_FCS_RANDOM_NUMBER_GEN_EXT:
		args.a0 =3D INTEL_SIP_SMC_ASYNC_FCS_RANDOM_NUMBER_EXT;
		args.a2 =3D p_msg->arg[0];
		args.a3 =3D p_msg->arg[1];
		args.a4 =3D svc_va_to_pa(ctrl, p_msg->payload);
		args.a5 =3D p_msg->payload_length;
		break;

On Agilex 5 (ctrl->use_dma_mem), svc_va_to_pa() returns 0 if
iommu_iova_to_phys() fails or the physical address exceeds U32_MAX, yet
stratix10_svc_async_send() does not check for 0 before invoking the SMC.
If firmware does not reject physical address 0, the SDM could DMA to
address 0x0; checking for !args.a4 (and likewise for the pre-existing
COMMAND_FCS_SDOS_DATA_EXT case) and aborting before invoke_fn() avoids
this.

[ ... ]

> diff --git a/drivers/firmware/socfpga-fcs-rng.c b/drivers/firmware/socfpg=
a-fcs-rng.c
> new file mode 100644
> index 0000000000000..4239789eb9d19
> --- /dev/null
> +++ b/drivers/firmware/socfpga-fcs-rng.c
> @@ -0,0 +1,118 @@

[ ... ]

> +	/* ATF accepts only whole 32-bit words, header included. */
> +	params.dst_len =3D round_down(min(u.size, FCS_RANDOM_MAX_SZ), 4);
> +	if (!params.dst_len)
> +		return -EINVAL;

[Severity: Medium]
Should this check reject params.dst_len <=3D RNG_RESP_HDR_SZ instead of only
zero?

A request with u.size in 4..15 rounds down to 4, 8, or 12 bytes, allocates
kernel and service-layer buffers, and submits an SDM transaction that
fcs_random_gen() always rejects with -EIO (while reporting error_code 0,
contradicting the EIO description in socfpga-fcs.rst).  On non-DMA genpool
platforms where min_alloc_order is 3, a 4- or 8-byte dst_len also
allocates only an 8-byte shared buffer for a command with a 12-byte SDM
response header.

[ ... ]

> +	ret =3D fcs_random_gen(priv, file, &params);
> +	if (ret >=3D 0) {
> +		u32 len =3D ret;
> +
> +		ret =3D 0;
> +		if (copy_to_user(u64_to_user_ptr(u.dst), buf + RNG_RESP_HDR_SZ, len) ||
> +		    put_user(len, &uioc->size))
> +			ret =3D -EFAULT;
> +	}
> +
> +	/* If an earlier step already failed, keep that error. */
> +	if (params.status_valid && put_user(params.status, &uioc->error_code) &&
> +	    !ret)
> +		ret =3D -EFAULT;

[Severity: Low]
Can uioc->size be overwritten even when FCS_IOC_RANDOM returns -EFAULT?

If put_user(len, &uioc->size) succeeds and the following
put_user(params.status, &uioc->error_code) faults (for example when struct
fcs_ioc_random straddles a page boundary), the ioctl fails with -EFAULT
after already modifying size, violating the documented UAPI contract that
size is unchanged on failure.  Writing uioc->error_code before uioc->size
preserves the contract.

> +	kfree_sensitive(buf);

[Severity: Low]
Should fcs_engine_step_locked() also wipe d_buf before calling
stratix10_svc_free_memory()?

fcs_random() clears its heap staging buffer with kfree_sensitive(buf), but
fcs_engine_step_locked() frees the service-layer bounce buffer d_buf
holding the same SDM DRBG output via dma_free_attrs() or gen_pool_free()
without calling memzero_explicit(d_buf, out_cap) first.

[ ... ]

> diff --git a/include/uapi/misc/socfpga-fcs-crypto.h b/include/uapi/misc/s=
ocfpga-fcs-crypto.h
> index 1bfeaeac1bc6f..0971a93e111ab 100644
> --- a/include/uapi/misc/socfpga-fcs-crypto.h
> +++ b/include/uapi/misc/socfpga-fcs-crypto.h

[ ... ]

> @@ -58,6 +57,33 @@ struct fcs_ioc_sdos {
>  	__u32 reserved;		/* must be 0 (in) */
>  };
> =20
> +/**
> + * struct fcs_ioc_random - argument for FCS_IOC_RANDOM
> + * @dst: user address of the output buffer, stored as ``__u64`` so the
> + *	 structure is the same for 32-bit and 64-bit callers. Must not be
> + *	 NULL (``EINVAL``). The kernel does not change it.
> + * @size: on entry, the number of bytes to request from the SDM. The ker=
nel
> + *	  caps it at 4080 and rounds it down to a multiple of 4. If the
> + *	  result is 0, the call fails with ``EINVAL``. The SDM reply starts
> + *	  with a 12-byte header, which the kernel checks and removes, so at
> + *	  most the rounded size minus 12 bytes are written to @dst. If the
> + *	  rounded size is 12 or less, the call fails with ``EIO``. On
> + *	  success, @size is set to the number of bytes written to @dst; on
> + *	  failure it is unchanged.
> + * @error_code: SDM status. Set it to 0 before the call. The kernel writ=
es it
> + *		whenever the request reached the SDM, even if the call fails,
> + *		and leaves it unchanged otherwise.
> + * @flags: must be 0 (``EINVAL`` otherwise). Reserved for future use.
> + * @reserved: must be 0 (``EINVAL`` otherwise).
> + */
> +struct fcs_ioc_random {
> +	__u64 dst;		/* __user ptr to output buffer (in) */
> +	__u32 size;		/* request size (in), random bytes written (out) */
> +	__s32 error_code;	/* SDM status (out); set to 0 before the call */
> +	__u32 flags;		/* must be 0 (in) */
> +	__u32 reserved;		/* must be 0 (in) */
> +};

[Severity: Medium]
Why does struct fcs_ioc_random.size require userspace to account for the
internal 12-byte SDM response header on input while returning only the
random byte count on output?

Reusing the struct across calls silently shrinks size by 12 bytes per
iteration until the call fails, callers passing sizeof(buf) receive 12
fewer bytes than expected, and no UAPI constants define the 12-byte header
or 4080-byte cap.  Treating size as the requested random byte count and
adding RNG_RESP_HDR_SZ in the kernel avoids leaking firmware framing into
the permanent UAPI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216083254.4178=
90-1-hang.suan.wang@altera.com?part=3D2
