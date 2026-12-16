Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456958;
	b=GAhV+/Q+7+aYEGELiAsrPyP5MgcFMiEpSFAHa3XfHvN4w8MLTGnq01uVQNaZYT3YTvoT
	 iEg30If2yuDWAvR7zPb1ubv++IrYOTE/n6zqWMcWKXefIJVHdONFVJnBuksROjC45pHtF
	 HTao+Rz+ozznthvHBct/e8xNeI3Sb/s10Pu+jGDEWP6M6o4JRvjerJcoI3xyTVUw0I4+q
	 5oh9BbF3UullTufZ17QZ4xxahH5zmz40vEuMv3vArZUJJUr9xsgFkBGK8kRra/IisXT2Q
	 xx3RwejT05MabqaIgFCi3YgY3iSj4xeiY9WbBzaBGn8v0oWsUQy2PRTDwu75RXn3Tyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=96+0bdBc9+osBUWDRyYU/pgGAvDJGpawMcxIrh5l/tY=;
	b=wpwhfAYLCwz6fXYMbu09wxv68/qDPGe5XcpPqy/jt0Q1U8/kz/j4o1cP3kU4YVMBs/HO
	 6+vWim2hgXEOpzCSaw1D30qfj/Ua7/NvfiM1ix2ObPEu6/EeekXmgM+PUvO/Pz57HpGyq
	 47dbinphCecuiQHrERTo4WNoorZzNMPTyc5tRYB26CYPKtrSgKkJAtF0VTsbix5zp+pnw
	 BVj75xRUEAbqywbPmYQmG0jkLWvz20e8PhIJU/FVs7wsY+ILmJoRv8wJowNuo2yAVqSS3
	 XVyNUyqCD7hdAYIRsDB+TKkwEnpTk4zInQ/rShkhxjAiB4AnpZaDu+9Gci6J0z5KSUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3J93fvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE4A606A320;
	Wed, 16 Dec 2026 21:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3J93fvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226451F00936;
	Wed, 16 Dec 2026 21:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456958;
	bh=96+0bdBc9+osBUWDRyYU/pgGAvDJGpawMcxIrh5l/tY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i3J93fvcgKLa0SSruXipxSC5PJlSyrAXkIE1cdoNV7uiekMtXCVGt+QLVPV/LFGEo
	 Erurpl7MkoptWnDXJ2kOACOkOScvJRQmo2wAtbRsoOAnzbOhJ9J+a6NFmvK5uc3+Sv
	 Vrtc7hp4I7dYbLgo+fS3/uzBKSbQa4FJrwF4cibwTBq6eqwhmw/Ias2MmF1SzDG7Ji
	 55nfETjPbiTrR2lJHnHmjE5JuS5i6pKnSu3t4RS6ggmMaS5IOtJrDgEGPwu2Zg5Mk9
	 fnWagbRLgmq0Ln776INuMYdpGai2MCqhaTlsv0g74sFcc3woZP+JOgktHTrazZdcel
	 PTAgfuDgZymgw==
Message-ID: <sashiko-outbox-273962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/37] tpm: Reuse a per-chip command buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ahmad
 Fatoum" <a.fatoum@pengutronix.de>, "Ard Biesheuvel" <ardb@kernel.org>, "David
 Gstir" <david@sigma-star.at>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jason
 A. Donenfeld" <Jason@zx2c4.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kees Cook" <kees@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Peter
 Huewe" <peterhuewe@gmx.de>, "Randy Dunlap" <rdunlap@infradead.org>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "sigma star Kernel Team" <upstream+dcp@sigma-star.at>, "Sumit
 Garg" <sumit.garg@kernel.org>
In-Reply-To: <20261216210111.2704474-9-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-9-jarkko@kernel.org>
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
Date: Wed, 16 Dec 2026 21:35:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tpm: tpm2_get_pcr_allocation() swallows positive TPM errors
- [Medium] tpm: st33zp24_pm_resume() races on chip->buf via
  tpm1_do_selftest()
--

commit fff840993e2fd89f7aba925606eddffdec2a0251
Author: Jarkko Sakkinen <jarkko@kernel.org>

tpm: Reuse a per-chip command buffer

This patch embeds a reusable command buffer in struct tpm_chip protected by
chip->tpm_mutex, wipes it in tpm_put_ops(), and converts internal TPM 1.2,
TPM 2.0, and trusted-key command paths to use it instead of per-command
kzalloc() allocations.

> diff --git a/drivers/char/tpm/tpm1-cmd.c b/drivers/char/tpm/tpm1-cmd.c
> index e4e1f0799da19..1f4e42db0cfae 100644
> --- a/drivers/char/tpm/tpm1-cmd.c
> +++ b/drivers/char/tpm/tpm1-cmd.c

[ ... ]

> @@ -598,13 +572,10 @@ int tpm1_pcr_read(struct tpm_chip *chip, u32 pcr_id=
x, u8 *res_buf)
>   */
>  static int tpm1_continue_selftest(struct tpm_chip *chip)
>  {
> -	struct tpm_buf *buf __free(kfree) =3D kzalloc(TPM_BUFSIZE, GFP_KERNEL);
> -	if (!buf)
> -		return -ENOMEM;
> +	struct tpm_buf *buf =3D tpm_chip_buf(chip);
> =20
> -	tpm_buf_init(buf, TPM_BUFSIZE);
> -	tpm_buf_reset(buf, TPM_TAG_RQU_COMMAND, TPM_ORD_CONTINUE_SELFTEST);
> -	return tpm_transmit_cmd(chip, buf, 0, "continue selftest");
> +	tpm_buf_init(buf, TPM_BUFSIZE, TPM_TAG_RQU_COMMAND, TPM_ORD_CONTINUE_SE=
LFTEST);
> +	return tpm_transmit_cmd(chip, 0, "TPM_ContinueSelfTest");
>  }

[Severity: Medium]
Can st33zp24_pm_resume() race with concurrent callers on chip->buf?

When tpm_dev->io_lpcpd is NULL,
drivers/char/tpm/st33zp24/st33zp24.c:st33zp24_pm_resume() calls
tpm_pm_resume(dev) and then tpm1_do_selftest(chip) without acquiring
tpm_try_get_ops(chip).  Once tpm_pm_resume() clears TPM_CHIP_FLAG_SUSPENDED,
a concurrent worker such as tpm_dev_async_work() on the non-freezable
tpm_dev_wq can acquire ops, use chip->buf, and zero it in tpm_put_ops()
while tpm1_continue_selftest() or tpm1_pcr_read() is actively using it:

CPU0                              CPU1
st33zp24_pm_resume()
  tpm_pm_resume(dev)
    /* clears SUSPENDED flag */
  tpm1_do_selftest(chip)          tpm_dev_async_work()
    tpm1_continue_selftest()        tpm_try_get_ops(chip)
      tpm_buf_init(...)             ...
                                    tpm_put_ops(chip)
                                      memzero_explicit(chip->buf, ...)
      tpm_transmit_cmd(...)  <-- data race on chip->buf

This can corrupt struct tpm_buf metadata or zero the buffer mid-command.
Running tpm1_do_selftest() before tpm_pm_resume() (matching
tpm_tis_resume()) or wrapping it in tpm_try_get_ops()/tpm_put_ops() would
serialize access to chip->buf.

[ ... ]

> diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
> index 5f66acc1b3b7b..b14e4afc2701b 100644
> --- a/drivers/char/tpm/tpm2-cmd.c
> +++ b/drivers/char/tpm/tpm2-cmd.c

[ ... ]

> @@ -606,20 +544,24 @@ ssize_t tpm2_get_pcr_allocation(struct tpm_chip *ch=
ip)
>  		marker =3D marker + sizeof_pcr_selection;
>  	}
> =20
> -	chip->nr_allocated_banks =3D nr_alloc_banks;
> +	for (i =3D 0; i < nr_alloc_banks; i++) {
> +		rc =3D tpm2_init_bank_info(chip, i);
> +		if (rc < 0)
> +			return rc;
> +	}
> =20
> -	return rc;
> +	chip->nr_allocated_banks =3D nr_alloc_banks;
> +	return 0;
>  }

[Severity: Medium]
Does this loop swallow positive TPM2_RC_* errors from
tpm2_init_bank_info()?

For an active PCR bank algorithm outside tpm2_hash_map[],
tpm2_init_bank_info() returns the raw result of tpm2_pcr_read(), which can
be a positive TPM error code that leaves bank->digest_size at 0.  Because
the loop only checks rc < 0 and the function now returns 0 instead of rc,
tpm_get_pcr_allocation() never sees the positive error to convert it to
-ENODEV, leaving chip->allocated_banks[] with an uninitialized 0-byte bank.
Checking if (rc) instead of if (rc < 0) would propagate the TPM error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210111.2704=
474-1-jarkko@kernel.org?part=3D8
