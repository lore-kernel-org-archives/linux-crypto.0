Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922252;
	b=S5rCVy6GVEN3XYeBWTNO/I8114ffZtQsQf3C0BMptyErOw+vkNJ4eocDvRS73k26KF2V
	 uSjXjJccJr5LPiXVcAqMqsqLAeAVMHTr0QSOXQI1K3kUuxluKlnvZnlijIYYI3t8T/g6Y
	 V64/ryWvzoaflxr6Fm4PAhDnAx3njJYv2ThBAAUk+od9F4xsY4+dq3kREUJGMXzEjaj1Y
	 R1FMEk0zznb8UrAC37EU86stU5xWwIheAGo6O+LObakq3Kkl7sAvCsl1pcp5j/McyZnku
	 bMR4P7cfatMxv6ChAAHIsi9/uAu01fjfomN/+OLgO8WyyJQZN2/JbcoULvob54b0oow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jjt8m6RlZA0znQ7DPWLdcT3vzOWvcqrbQZUSuWN3wZ8=;
	b=1erd/qnww9LtS9FuWpVqVLPou9oUnLtIS4eaeWme9e49N1j8WlQ2FFWQwhtcZwHM7eu5
	 PuUxcpaXZxDcNvdV1lhc5feVm+l9yXY70AX4gglZtgGk3gWdo1xm33SwCcqOzyrD4CeLo
	 YvqJMAZIDPMjsZ1MyAKDXmslN0RAVMRYjD1Jx/qFJwcDGqf7i4ysSuiNh8nDk9kOaNgAD
	 bFaeLUwrm3sFnnjzKFPLte1Er8Jk0Gl2HMfaz9+U6C48llqs74iItvwtVBHlKOrTvh6Xg
	 DISYX1fW1SMdHMprTYZisERY9wlEvkvrZEpLCbismS0TodVYfXh7JB3jwiXocDoffmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNLT8VWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756DD606A31A;
	Tue, 22 Dec 2026 06:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNLT8VWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708491F000D9;
	Tue, 22 Dec 2026 06:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922252;
	bh=Jjt8m6RlZA0znQ7DPWLdcT3vzOWvcqrbQZUSuWN3wZ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QNLT8VWiAfYxP+134pLR5vP72A18lT+PMgU5dCe2HdR+E91/TKrFCYWwLnGjx0RjW
	 pBElPrGV354EH0yO7PDHU8cKvKJAJvjUT7uHViUz0UvTXcrgXX5fbK4ZtLLq1QLgRt
	 s4MerXYcwTNzA43UVb5LcBpKzUVcpeAR0HfbkU8nBM4mXCKOAoT0wrsdjWSqZckmcA
	 /TztAgoXJiYwj6zmD83F6/8hqeNAlr2UQGcSfq9HW94dmxtspe+gZUropkF+Y1PBqJ
	 ChsTKsXte2QGLTLO9XjTw5lx40UK4b3uUiDL5OfwXmAzK2IXtQH3/EuHXWI9HEQJo5
	 wF63fAo0LopMA==
Message-ID: <sashiko-outbox-283895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] soc: qcom: ice: Migrate to the TZ agnostic ICE
 APIs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harshal Dev" <harshal.dev@oss.qualcomm.com>, "Eric Biggers" <ebiggers@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, "Neeraj
 Soni" <neeraj.soni@oss.qualcomm.com>, "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>, "Sumit
 Garg" <sumit.garg@oss.qualcomm.com>, "Selvam Sathappan Periakaruppan" <selvam.periakaruppan@oss.qualcomm.com>, "Jens
 Wiklander" <jens.wiklander@oss.qualcomm.com>
Cc: "Basant Kumar" <basantk@qti.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-3-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
 <20261222-ice-migrate-tee-svc-v3-3-223c4c4d630b@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 06:50:51 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Critical] soc: qcom: ice: uninitialized out_buf passed to
  memzero_explicit()
- [High] soc: qcom: Kconfig select QCOM_ICE_TEE breaks builds without
  TEE
- [High] soc: qcom: ice: NULL deref of __scm in
  qcom_ice_tz_svc_is_available()
- [High] soc: qcom: ice: NULL deref of __ice_tee via
  qcom_ice_get_tz_intf()
- [High] soc: qcom: ice: premature -EOPNOTSUPP instead of -EPROBE_DEFER
  on probe
- [High] soc: qcom: ice: NULL __ice_tee deref from
  qcom_ice_get_tz_intf()
- [High] soc: qcom: ice: premature -EOPNOTSUPP in qcom_ice_create()
  disables ICE
- [High] soc: qcom: ice: NULL __scm deref in
  qcom_ice_tz_svc_is_available()
- [High] soc: qcom: ice: UAF of __ice_tee and TEE context on
  qcom_ice_tee_remove()
- [Medium] soc: qcom: ice: unratelimited dev_err() allows unprivileged
  log flooding
--

commit b4ab00f94e3c47830aafd8b60c40c11cf934cb64
Author: Harshal Dev <harshal.dev@oss.qualcomm.com>

soc: qcom: ice: Migrate to the TZ agnostic ICE APIs

This commit updates the Qualcomm ICE driver to dispatch TrustZone operations
to either the SCM or TEE backend at runtime and selects QCOM_ICE_TEE in
Kconfig.

> diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
> index 535c8619197b3..8dc75c252f52b 100644
> --- a/drivers/soc/qcom/Kconfig
> +++ b/drivers/soc/qcom/Kconfig
> @@ -296,6 +296,7 @@ endif
>  config QCOM_INLINE_CRYPTO_ENGINE
>  	tristate
>  	select QCOM_SCM
> +	select QCOM_ICE_TEE

[Severity: High]
Does unconditionally selecting QCOM_ICE_TEE break builds when TEE is disabl=
ed
or modular, or on big-endian configs?

QCOM_ICE_TEE depends on TEE and !CPU_BIG_ENDIAN, while MMC_SDHCI_MSM and
SCSI_UFS_QCOM select QCOM_INLINE_CRYPTO_ENGINE without those dependencies.
With CONFIG_TEE=3Dn (or CONFIG_QCOM_INLINE_CRYPTO_ENGINE=3Dy and CONFIG_TEE=
=3Dm),
Kconfig warns of unmet direct dependencies and linking fails on undefined
tee_* symbols.

Providing !IS_REACHABLE(CONFIG_QCOM_ICE_TEE) stubs in qcom_ice_tee.h (simil=
ar
to QCOM_PAS_TEE) would keep the TEE backend optional without breaking
SCM-only builds.

> diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
> index e256595b9826f..2d6262e7b87cb 100644
> --- a/drivers/soc/qcom/ice.c
> +++ b/drivers/soc/qcom/ice.c

[ ... ]

> @@ -113,11 +119,104 @@ struct qcom_ice {
>  	bool use_hwkm;
>  	bool hwkm_init_complete;
>  	u8 hwkm_version;
> +	enum qcom_ice_tz_intf tz_intf;
>  };
> =20
>  static DEFINE_XARRAY(ice_handles);
>  static DEFINE_MUTEX(ice_mutex);
> =20
> +static bool qcom_ice_tz_is_available(void)
> +{
> +	return (qcom_scm_is_available() || qcom_ice_tee_is_available());
> +}
> +
> +static bool qcom_ice_tz_svc_is_available(void)
> +{
> +	return (qcom_scm_ice_available() || qcom_ice_tee_svc_available());
> +}

[Severity: High]
Can qcom_ice_tz_svc_is_available() dereference a NULL __scm pointer when
OP-TEE is available without QCOM SCM?

On an OP-TEE-only platform (or when OP-TEE probes before qcom_scm),
qcom_ice_tz_is_available() returns true via qcom_ice_tee_is_available() whi=
le
__scm is still NULL.  qcom_ice_tz_svc_is_available() then unconditionally
calls qcom_scm_ice_available(), which dereferences __scm->dev and crashes at
boot.

Guarding the call with qcom_scm_is_available() prevents the NULL dereferenc=
e.
Splitting availability, service readiness, and backend selection across
separate unlocked checks in qcom_ice_create() also leaves a TOCTOU window
where a caller can enter qcom_ice_tee_*() without executing
smp_load_acquire(&__ice_tee).

> +static enum qcom_ice_tz_intf qcom_ice_get_tz_intf(void)
> +{
> +	if (qcom_ice_tee_is_available())
> +		return ICE_TZ_TEE_INTERFACE;
> +	else
> +		return ICE_TZ_SCM_INTERFACE;
> +}

[Severity: High]
Will qcom_ice_get_tz_intf() select ICE_TZ_TEE_INTERFACE while __ice_tee is
NULL?

qcom_ice_tee_is_available() only checks whether an OP-TEE tee_device exists,
not whether qcom_ice_tee_probe() has initialized __ice_tee (which is what
qcom_ice_tee_svc_available() checks).  If an OP-TEE device is present witho=
ut
the ICE PTA while SCM provides ICE, qcom_ice_create() passes the service
check via SCM, sets engine->tz_intf to ICE_TZ_TEE_INTERFACE, and then crash=
es
on __ice_tee->session_id in qcom_ice_check_supported() ->
qcom_ice_tz_has_wrapped_key_support() (or on the first keyslot operation).

This also leaves a TOCTOU race if OP-TEE registers its tee_device between
qcom_ice_tz_svc_is_available() and qcom_ice_get_tz_intf().  Selecting the
backend atomically from the same readiness check avoids both issues.

[ ... ]

> +static int qcom_ice_tz_derive_sw_secret(struct qcom_ice *ice, const u8 *=
eph_key,
> +					size_t eph_key_size, u8 *sw_secret,
> +					size_t sw_secret_size)
> +{
> +	if (ice->tz_intf =3D=3D ICE_TZ_SCM_INTERFACE)
> +		return qcom_scm_derive_sw_secret(eph_key, eph_key_size,
> +						 sw_secret, sw_secret_size);
> +
> +	return qcom_ice_tee_derive_sw_secret(eph_key, eph_key_size, sw_secret,
> +					     sw_secret_size);
> +}

[Severity: Critical]
Does routing qcom_ice_derive_sw_secret() (and prepare_key/import_key) to
qcom_ice_tee_wrapped_key_call() pass an uninitialized out_buf to
memzero_explicit()?

drivers/firmware/qcom/qcom_ice_tee.c:qcom_ice_tee_wrapped_key_call() {
	...
	u8 *in_buf;
	u8 *out_buf;
	...
	ret =3D tee_client_invoke_func(__ice_tee->ctx, &inv_arg, param);
	if (ret < 0 || inv_arg.ret !=3D 0) {
		...
		goto exit;
	}

	if (out && out_size) {
		out_buf_size =3D param[1].u.memref.size;
		if (out_size !=3D out_buf_size) {
			ret =3D -EINVAL;
			goto exit;
		}

		out_buf =3D tee_shm_get_va(out_shm, 0);
	...
exit:
	...
	if (out_shm && !IS_ERR(out_shm)) {
		if (out_buf && !IS_ERR(out_buf))
			memzero_explicit(out_buf, out_size);
		tee_shm_free(out_shm);
	}
}

An unprivileged local user can hit this via FS_IOC_ADD_ENCRYPTION_KEY with
FSCRYPT_KEY_SPEC_TYPE_IDENTIFIER, FSCRYPT_ADD_KEY_FLAG_HW_WRAPPED, and an
invalid wrapped key.  Both goto exit paths jump to cleanup with out_shm
allocated while out_buf is still uninitialized on the stack, zeroing 32 to
100 bytes at an arbitrary address (or oopsing) and leaving out_shm unwiped =
on
size mismatch.

[ ... ]

> @@ -473,9 +572,9 @@ int qcom_ice_derive_sw_secret(struct qcom_ice *ice,
>  			      const u8 *eph_key, size_t eph_key_size,
>  			      u8 sw_secret[BLK_CRYPTO_SW_SECRET_SIZE])
>  {
> -	int err =3D qcom_scm_derive_sw_secret(eph_key, eph_key_size,
> -					    sw_secret,
> -					    BLK_CRYPTO_SW_SECRET_SIZE);
> +	int err =3D qcom_ice_tz_derive_sw_secret(ice, eph_key, eph_key_size,
> +					       sw_secret,
> +					       BLK_CRYPTO_SW_SECRET_SIZE);

[Severity: Medium]
Can an unprivileged user flood the kernel log through this path when using
the TEE backend?

fscrypt_ioctl_add_key() allows unprivileged users to pass arbitrary wrapped
key bytes to qcom_ice_derive_sw_secret() via FS_IOC_ADD_ENCRYPTION_KEY.
Unlike qcom_scm_derive_sw_secret(), qcom_ice_tee_wrapped_key_call() emits an
unratelimited dev_err() on every failed invocation.  Switching that log to
dev_err_ratelimited() avoids unbounded dmesg flooding.

[ ... ]

> @@ -565,11 +664,11 @@ static struct qcom_ice *qcom_ice_create(struct devi=
ce *dev,
>  {
>  	struct qcom_ice *engine;
> =20
> -	if (!qcom_scm_is_available())
> +	if (!qcom_ice_tz_is_available())
>  		return ERR_PTR(-EPROBE_DEFER);
> =20
> -	if (!qcom_scm_ice_available()) {
> -		dev_warn(dev, "ICE SCM interface not found\n");
> +	if (!qcom_ice_tz_svc_is_available()) {
> +		dev_warn(dev, "ICE firmware service interface not found\n");
>  		return ERR_PTR(-EOPNOTSUPP);
>  	}

[Severity: High]
Can this return -EOPNOTSUPP prematurely and permanently disable ICE during
boot?

optee_probe() registers optee->teedev before optee_enumerate_devices() prob=
es
qcom_ice_tee (which also defaults to a loadable module), and qcom_scm probes
at subsys_initcall before OP-TEE initializes at module_init.  In either case
qcom_ice_tz_is_available() returns true while qcom_ice_tz_svc_is_available()
is still false.

qcom_ice_create() then returns -EOPNOTSUPP instead of -EPROBE_DEFER,
qcom_ice_probe() caches ERR_PTR(-EOPNOTSUPP) in ice_handles, and ufs-qcom a=
nd
sdhci-msm treat -EOPNOTSUPP as permanent lack of ICE support for the rest of
the boot.

> @@ -579,6 +678,7 @@ static struct qcom_ice *qcom_ice_create(struct device=
 *dev,
> =20
>  	engine->dev =3D dev;
>  	engine->base =3D base;
> +	engine->tz_intf =3D qcom_ice_get_tz_intf();

[Severity: High]
Is there anything preventing a use-after-free of __ice_tee and its TEE
context if qcom-ice-tee is unbound or removed?

Unlike qcom_scm_driver, qcom_ice_tee_driver does not set suppress_bind_attrs
and implements .remove =3D qcom_ice_tee_remove.  qcom_ice_create() binds to=
 the
TEE backend without a device_link or reference count, and
qcom_ice_tee_remove() closes the session and context (freeing ctx and
ctx->data) and lets devres free __ice_tee without clearing __ice_tee to NULL
or waiting for in-flight callers:

CPU0                              CPU1
qcom_ice_tz_set_key()
  qcom_ice_tee_set_key()
    tee_client_invoke_func()
      optee_invoke_func()
        find_session()
                                  qcom_ice_tee_remove()
                                    tee_client_close_session()
                                    tee_client_close_context()
                                      kfree(ctx)
                                    devres frees __ice_tee
        ... uses ctx              <-- use-after-free

Because __ice_tee is left dangling, every subsequent qcom_ice_tz_*() call
after unbind or OP-TEE teardown also dereferences freed __ice_tee and
__ice_tee->ctx.  Creating a device_link to the qcom-ice-tee device (or
suppressing bind/unbind and synchronizing teardown) would keep the backend
alive for the lifetime of the ICE consumer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ice-migrat=
e-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com?part=3D3
