Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922236;
	b=UDsMwzv805vVlpb+V0jwQCOBt8PI8goiMvqR/h/py00uum+uMK3tf0dEHeH+gUhchb+z
	 7i3deKdPuxoDbHBDfNnIXdXsmG5y+VGFZw46AFUa4SEBE+2FnAjC+3Mg0JYnK25aF+5J9
	 NN/1UzX0ipmmYZTcP3bdRaRvNfFkmFv6wCvhFtb4z7hzY0jkHFvakl/mNQgz35OeasJwa
	 LAoRe41JPmjN10bOwgS2Rwz5UzqUnIivITDJPOy+kfnE3Y8pB/nL66GHjVoJdDu7JgzWz
	 EDpU7CQGou7CWDwIRUbtJs7NBtiFeNTTCHaThrcUIDjGyIvty4QhZE4gmPKJsF+PAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=csIy5gYjcnAN1RspJng5rpcI1HGL2Cub0YGOcmv2DV0=;
	b=0O4pLO06PCAmET60butAXMq9O8gBWZgYIFue/dC43Yutp82iP7+A+yGfH9vd1v+sA3cE
	 HTxK95NJxKhhYpDBfPeLGecluRPVqrFoh1HiolIYWUspxGS/IBgVMwJSpo7Vfe+/O1naR
	 Sh/49zwtVAA0SZQ17Jnv4/lb141CEDkIaUIHXqh0TxSVs1Ap5PbND4GMguRVgHbFMA+ZE
	 +yT3PRRi5mIC8JWMnhzOr5vGwYFCa9PNYoFS1MOQ38NPQa91Xd5LVlnlHv3g/Z6ogvCxa
	 NVG54u5CxF0ljM1l2r5pA7qS6LsZGhvzrnA43Bz20TZO2Sq/kAxF56bg1v+xebR6xpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln6LbyJP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617B9606A31A;
	Tue, 22 Dec 2026 06:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln6LbyJP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCC0B1F000D9;
	Tue, 22 Dec 2026 06:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922236;
	bh=csIy5gYjcnAN1RspJng5rpcI1HGL2Cub0YGOcmv2DV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ln6LbyJPgrtSy2TwIFEl7BRxkfSKPVNG3KrfPJfbR1IJdmLuph70roKexyKXwUIK6
	 zL168JiiSFZIcgjOw/oxwmebP3gXPgBZZwKtlqE/bFYwnqmxxyfjO3gp+OtIqtZ2XQ
	 vw0SkUZ1q/i9oNGfKPQIU54qI8wH+dpBxsjUoHOgLYXnu1lwrbFWmcXTW8HWUgS738
	 eD36OJdJWTahFyL+umLz1EqfzC2s5k8wP5CxRvjsFKpfKV1b67wJMUbv1UZQ4SaBS/
	 4FgNCiqQVFeNCpDulPqSCl0DYh6K7qRfUyCmgKiRAuhWD1GAk5GbMclAhV2eTRVYog
	 QrM0unf80pZ6Q==
Message-ID: <sashiko-outbox-283894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] firmware: qcom: Add a TEE bus based ICE back-end
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harshal Dev" <harshal.dev@oss.qualcomm.com>, "Eric Biggers" <ebiggers@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, "Neeraj
 Soni" <neeraj.soni@oss.qualcomm.com>, "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>, "Sumit
 Garg" <sumit.garg@oss.qualcomm.com>, "Selvam Sathappan Periakaruppan" <selvam.periakaruppan@oss.qualcomm.com>, "Jens
 Wiklander" <jens.wiklander@oss.qualcomm.com>
Cc: "Basant Kumar" <basantk@qti.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-2-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
 <20261222-ice-migrate-tee-svc-v3-2-223c4c4d630b@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 06:50:31 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] firmware: qcom: uninitialized out_buf passed to
  memzero_explicit()
- [High] firmware: qcom: dangling __ice_tee UAF and unguarded
  dereferences
- [High] firmware: qcom: missing qcom_ice_tee.h stubs and Kconfig
  dependency mismatch
- [Medium] firmware: qcom: unzeroed ICE key SHM buffers freed on error
  paths
- [Medium] firmware: qcom: qcom_ice_tee_is_available() races OP-TEE PTA
  probe
- [Low] firmware: qcom: promptless QCOM_ICE_TEE Kconfig breaks
  COMPILE_TEST
- [Low] firmware: qcom: ICE TEE client includes internal
  linux/tee_core.h
--

commit 588b767f9e099aeabda2070c1db2034004287689
Author: Harshal Dev <harshal.dev@oss.qualcomm.com>

firmware: qcom: Add a TEE bus based ICE back-end

This commit adds a TEE client driver that forwards Inline Crypto Engine
(ICE) requests to the OP-TEE ICE Pseudo-TA, supporting key management
and hardware-wrapped key operations.

> diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
> index 3ad22f8fc3e5f..e2b61a9a2a2fa 100644
> --- a/drivers/firmware/qcom/Kconfig
> +++ b/drivers/firmware/qcom/Kconfig
> @@ -25,6 +25,16 @@ config QCOM_PAS_TEE
>  	  Enable the generic Peripheral Authentication Service (PAS) provided
>  	  by the firmware TEE implementation as the backend.
> =20
> +config QCOM_ICE_TEE
> +	tristate
> +	depends on ARCH_QCOM || COMPILE_TEST
> +	depends on TEE
> +	depends on !CPU_BIG_ENDIAN
> +	default m if ARCH_QCOM
> +	help
> +	  Enable the generic Inline Crypto Engine (ICE) firmware service with
> +	  TEE implementation as a backend.
> +

[Severity: Low]
Should QCOM_ICE_TEE have a prompt string on tristate, like QCOM_PAS_TEE
above it?  Without a prompt, the help text is unreachable, COMPILE_TEST
builds without ARCH_QCOM leave the driver disabled, and ARCH_QCOM builds
with CONFIG_MODULES=3Dn cannot enable it on their own.

> diff --git a/drivers/firmware/qcom/qcom_ice_tee.c b/drivers/firmware/qcom=
/qcom_ice_tee.c
> new file mode 100644
> index 0000000000000..ef71dca58833a
> --- /dev/null
> +++ b/drivers/firmware/qcom/qcom_ice_tee.c
> @@ -0,0 +1,396 @@

[ ... ]

> +#include <linux/tee_core.h>

[Severity: Low]
Does this TEE client driver need to include linux/tee_core.h?  That header
is internal to TEE provider drivers under drivers/tee/, whereas client
drivers such as qcom_pas_tee.c include linux/tee_drv.h where struct
tee_device is opaque.  Exposing a client helper to release the device from
tee_find_device() would avoid reaching into &tee->dev in
qcom_ice_tee_is_available().

[ ... ]

> +	ret =3D tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
> +	if (ret < 0 || inv_arg.ret !=3D 0) {
> +		dev_err(__ice_tee->dev,
> +			"ICE generate_key failed, ret=3D%d, err=3D0x%x\n",
> +			ret, inv_arg.ret);
> +		ret =3D ret ?: -EINVAL;
> +		goto exit;
> +	}
> +
> +	buf =3D tee_shm_get_va(key_shm, 0);
> +	if (IS_ERR(buf)) {
> +		ret =3D PTR_ERR(buf);
> +		goto exit;
> +	}
> +
> +	out_size =3D param[0].u.memref.size;
> +	if (out_size !=3D lt_key_size) {
> +		ret =3D -EINVAL;
> +		goto clear;
> +	}
> +
> +	memcpy(lt_key, buf, out_size);
> +clear:
> +	memzero_explicit(buf, lt_key_size);
> +exit:
> +	tee_shm_free(key_shm);
> +	return ret;

[Severity: Medium]
As reported by Konrad Dybcio on v1 [1], can these error paths free key_shm
without wiping key material first?

tee_shm_free() returns dynamic shared memory pages directly to the buddy
allocator via free_pages_exact() without clearing them.  Because
tee_shm_get_va() is deferred until after tee_client_invoke_func(), a
failure after the TA writes partial key data into key_shm skips
memzero_explicit().

qcom_ice_tee_wrapped_key_call() has the same issue for out_shm on an
invoke failure or an out_size !=3D out_buf_size mismatch, where OP-TEE may
have already written key material or plaintext sw_secret into out_shm.
Fetching the virtual address right after tee_shm_alloc_kernel_buf() would
allow the exit path to wipe the buffer unconditionally.

[ ... ]

> +	struct tee_shm *in_shm =3D NULL;
> +	struct tee_shm *out_shm =3D NULL;
> +	size_t out_buf_size;
> +	u8 *in_buf;
> +	u8 *out_buf;
> +	int ret;

[ ... ]

> +	ret =3D tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
> +	if (ret < 0 || inv_arg.ret !=3D 0) {
> +		dev_err(__ice_tee->dev,
> +			"ICE cmd %u failed, ret=3D%d, err=3D0x%x\n",
> +			cmd, ret, inv_arg.ret);
> +		ret =3D ret ?: -EINVAL;
> +		goto exit;
> +	}
> +
> +	if (out && out_size) {
> +		out_buf_size =3D param[1].u.memref.size;
> +		if (out_size !=3D out_buf_size) {
> +			ret =3D -EINVAL;
> +			goto exit;
> +		}
> +
> +		out_buf =3D tee_shm_get_va(out_shm, 0);
> +		if (IS_ERR(out_buf)) {
> +			ret =3D PTR_ERR(out_buf);
> +			goto exit;
> +		}
> +		memcpy(out, out_buf, out_buf_size);
> +	}
> +exit:
> +	if (in_shm && !IS_ERR(in_shm)) {
> +		if (in_buf && !IS_ERR(in_buf))
> +			memzero_explicit(in_buf, in_size);
> +		tee_shm_free(in_shm);
> +	}
> +	if (out_shm && !IS_ERR(out_shm)) {
> +		if (out_buf && !IS_ERR(out_buf))
> +			memzero_explicit(out_buf, out_size);
> +		tee_shm_free(out_shm);
> +	}

[Severity: Critical]
Can this pass an uninitialized out_buf pointer to memzero_explicit()?

out_buf is left uninitialized on the stack while out_shm is allocated
before tee_client_invoke_func().  If tee_client_invoke_func() fails or
out_size !=3D out_buf_size, control jumps to exit before out_buf is
assigned, so memzero_explicit(out_buf, out_size) overwrites out_size bytes
at a wild address.

An unprivileged local user can reach this via FS_IOC_ADD_ENCRYPTION_KEY
with FSCRYPT_KEY_SPEC_TYPE_IDENTIFIER and FSCRYPT_ADD_KEY_FLAG_HW_WRAPPED
by supplying an invalid wrapped key to fscrypt_derive_sw_secret() ->
qcom_ice_tee_derive_sw_secret(), causing kernel memory corruption or a
panic.

[ ... ]

> +bool qcom_ice_tee_is_available(void)
> +{
> +	struct tee_device *tee =3D tee_find_device(optee_ctx_match);
> +
> +	if (tee) {
> +		put_device(&tee->dev);
> +		return true;
> +	}
> +
> +	return false;
> +}
> +EXPORT_SYMBOL_GPL(qcom_ice_tee_is_available);

[Severity: Medium]
Can qcom_ice_tee_is_available() race with OP-TEE PTA enumeration during
boot?

In optee_probe(), tee_device_register(optee->teedev) publishes the TEE
device on tee_class before optee_enumerate_devices() probes the ICE PTA
and sets __ice_tee:

CPU0                                CPU1
optee_probe()
  tee_device_register(optee->teedev)
                                    qcom_ice_create()
                                      qcom_ice_tee_is_available() -> true
                                      qcom_ice_tee_svc_available() -> false
                                      return -EOPNOTSUPP  <-- probe fails
  optee_enumerate_devices(...)
    qcom_ice_tee_probe()
      smp_store_release(&__ice_tee, ...)

In commit "soc: qcom: ice: Migrate to the TZ agnostic ICE APIs",
qcom_ice_create() only returns -EPROBE_DEFER when
qcom_ice_tee_is_available() is false, and fails permanently with
-EOPNOTSUPP when qcom_ice_tee_svc_available() is false, leaving ICE
disabled for the boot.

[ ... ]

> +	smp_store_release(&__ice_tee, ice_tee);
> +
> +	return 0;
> +
> +err_sess:
> +	tee_client_close_context(ice_tee->ctx);
> +	return ret;
> +}
> +
> +static void qcom_ice_tee_remove(struct tee_client_device *teedev)
> +{
> +	tee_client_close_session(__ice_tee->ctx, __ice_tee->session_id);
> +	tee_client_close_context(__ice_tee->ctx);
> +}

[Severity: High]
Does qcom_ice_tee_remove() leave a dangling __ice_tee pointer and race
with concurrent callers?

qcom_ice_tee_remove() closes the session and frees ice_tee->ctx via
tee_client_close_context(), after which devres frees ice_tee, without
clearing __ice_tee or draining in-flight API calls:

CPU0                              CPU1
qcom_ice_tee_remove()             qcom_ice_tee_invalidate_key()
  tee_client_close_session(...)
  tee_client_close_context(ctx)
    kfree(ctx)
  devres_release_all()
    kfree(ice_tee)
                                  tee_client_invoke_func(__ice_tee->ctx,
                                                         ...)
                                    <-- use-after-free

Because __ice_tee remains non-NULL, qcom_ice_tee_svc_available() also
continues returning true after unbind, so later calls hit the same
use-after-free.

In addition, the operational functions (such as
qcom_ice_tee_invalidate_key() and qcom_ice_tee_has_wrapped_key_support())
dereference __ice_tee directly without smp_load_acquire() or a NULL check;
in commit "soc: qcom: ice: Migrate to the TZ agnostic ICE APIs", calling
qcom_ice_tee_has_wrapped_key_support() before __ice_tee is published
triggers a NULL pointer dereference.  Synchronizing teardown with a lock
or SRCU and checking the loaded pointer for NULL would avoid both issues.

> diff --git a/include/linux/firmware/qcom/qcom_ice_tee.h b/include/linux/f=
irmware/qcom/qcom_ice_tee.h
> new file mode 100644
> index 0000000000000..08afa23eb9d0a
> --- /dev/null
> +++ b/include/linux/firmware/qcom/qcom_ice_tee.h
> @@ -0,0 +1,32 @@

[ ... ]

> +int qcom_ice_tee_invalidate_key(u32 index);
> +int qcom_ice_tee_set_key(u32 index, const u8 *key, u32 key_size,
> +			 enum qcom_ice_cipher cipher, u32 data_unit_size);
> +int qcom_ice_tee_generate_key(u8 *lt_key, size_t lt_key_size);
> +int qcom_ice_tee_import_key(const u8 *raw_key, size_t raw_key_size,
> +			    u8 *lt_key, size_t lt_key_size);
> +int qcom_ice_tee_prepare_key(const u8 *lt_key, size_t lt_key_size,
> +			     u8 *eph_key, size_t eph_key_size);
> +int qcom_ice_tee_derive_sw_secret(const u8 *eph_key, size_t eph_key_size,
> +				  u8 *sw_secret, size_t sw_secret_size);
> +bool qcom_ice_tee_has_wrapped_key_support(void);
> +bool qcom_ice_tee_svc_available(void);
> +bool qcom_ice_tee_is_available(void);

[Severity: High]
Should these declarations provide IS_REACHABLE(CONFIG_QCOM_ICE_TEE)
fallback stubs?

QCOM_ICE_TEE depends on TEE and !CPU_BIG_ENDIAN, but without fallback
stubs or an ops registration layer, commit "soc: qcom: ice: Migrate to the
TZ agnostic ICE APIs" unconditionally selects QCOM_ICE_TEE from
QCOM_INLINE_CRYPTO_ENGINE.  Because MMC_SDHCI_MSM and SCSI_UFS_QCOM select
QCOM_INLINE_CRYPTO_ENGINE without depending on TEE or !CPU_BIG_ENDIAN,
this causes unmet Kconfig dependency warnings and link failures on
CONFIG_TEE=3Dn, CONFIG_CPU_BIG_ENDIAN=3Dy, or built-in ICE with CONFIG_TEE=
=3Dm.

[1] https://lore.kernel.org/r/0b389532-a917-49fc-a827-3b90d3ffd95b@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ice-migrat=
e-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com?part=3D2
