Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634610;
	b=lv0SKxfaRHQ42DazYe/UJJNA32Ks7xSsg3ghYagf7/TWYeD/atovlmcc4T1kyRyfZpZ/
	 TpczskiDEwJytHHkOmeEeTuEhtHB/v/9eeHYz4G0vcUPNh5mh3Ft2UuvJ6IhVJblsn2RB
	 cvJtrrHxh07UoH0odg4I2/lRJpqClgGmk7y9qRyoIyyr9hY1MXhuvy+2RUgjpyFJJXRwc
	 6crq5kmE4TmnB8fatVdW22BHfg/maa2k0CK/BaHj4AKEkQDhCGyvqgcgOosepGYrPYOAQ
	 2LcwQ0HZeF4YS5JqSqKqrZVgtHYSQItFq0shgcqLhlLGY9rA+JG9yKDXu6XGIzUKkMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GGvo5PqOXIQMQ0noAbY1zY1khhkNGoHJDsRdTKM39tQ=;
	b=boH/2SRIl1Ee20ygiisAhd3A5+RZht7A1JEXfoDV49T3+V8vy6NsNZWe336wK1foiz8x
	 vrjcdZ9ohnqOUSrMAoCxr1BZYT7zPc1A1bnUkqYryEaURSCp0gUxS3nInw3qeh9MrK54K
	 ovN4iR+GhKza4DpLIaImGjCJpAkFaGt3gKHMWHPHT6HUuDiizQeiDk7qxij6GRLuquz0H
	 PRAhXwgeAjZeMCv7I4Pf0ZD7h/OEyMk01O67vZ4PTMJNyP+CSlwX2tqzL6KuBP8xOHVdk
	 CfXz5KwcAMkgOSXHihZgT7/Gf8nJQ0TaBdFXQXa8OAwONe6YrSTWeOEabwwUwVAeRJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vc4DDePs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6E4606A31F;
	Wed, 30 Dec 2026 12:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vc4DDePs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A199A1F000DA;
	Wed, 30 Dec 2026 12:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634610;
	bh=GGvo5PqOXIQMQ0noAbY1zY1khhkNGoHJDsRdTKM39tQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vc4DDePs42Y2bvPPjWNcG9pr822OUMCNxKkK07oN66m8TRgzDdK1CfFbum9FcOdtI
	 BZuC3VXsFqP6NUlLEZqH8qomizYP4RgZHU5fRt/EUdDDd4l1hfA2KVMJ0NddmFDtnU
	 itLCgR+qXkG0xQozKlCslTfEk+RDzv57LePPv2Vk3k/y1ZbETCAwyQBtySfqtWyRvf
	 vc9xZDyBCAH9qZDu+2GKnOAKJK2wwMFVTZsXMwfXYm7TCHI+74JVa2kDtPUGv2lb30
	 W3zswVWkr8J03TgBLno1XJMbSUOUGUYkLK2fI3PI3gu0rw05R3jB93wV+w+5fXd3BP
	 UeXR07Ai4FqQw==
Message-ID: <sashiko-outbox-292809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] soc: qcom: ice: unwind clocks and propagate self-test
 failures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sirius Crimson" <crimson1984@foxmail.com>, "Abel Vesa" <abelvesa@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org
In-Reply-To: <20261230-qcom-ice-resume-fixes-v1-1-b0fc39959c10@foxmail.com>
References: <20261230-qcom-ice-resume-fixes-v1-1-b0fc39959c10@foxmail.com>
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
Date: Wed, 30 Dec 2026 12:43:27 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] soc: qcom: ice: unlocked hwkm_init_complete clear in
  qcom_ice_enable() races
- [Medium] soc: qcom: ice: qcom_ice_evict_key() skips HWKM check and
  slot translation
- [Medium] soc: qcom: ice: qcom_ice_resume() clock unwind causes MMIO
  fault and underflow
- [Low] soc: qcom: ice: missing Fixes trailers for clock leak and HWKM
  fixes
--

commit effadc838963a4e0f2af9292477c7af2cad20777
Author: Sirius Crimson <crimson1984@foxmail.com>

> soc: qcom: ice: unwind clocks and propagate self-test failures
>
> qcom_ice_wait_bist_status() and qcom_ice_resume() currently leave ICE
> clocks enabled, keep hwkm_init_complete set, and report success when
> clock enabling or HWKM built-in self-test (BIST) fails:
>
> - Clear ice->hwkm_init_complete at the start of qcom_ice_hwkm_init()
>   and on any error in qcom_ice_wait_bist_status(), setting it to true
>   only after BIST polling and HWKM status checks succeed. This avoids
>   leaving HWKM marked ready on a BIST timeout or status mismatch in
>   both qcom_ice_enable() and qcom_ice_resume().
> - Return -EIO from qcom_ice_wait_bist_status() when HWKM status bits
>   do not match instead of silently returning 0, so callers observe the
>   failure and cannot treat an uninitialized HWKM as ready. Update the
>   stale comments to match this behavior.
> - In qcom_ice_resume(), disable and unprepare ice->core_clk when
>   enabling ice->iface_clk fails instead of leaking the core clock.
> - In qcom_ice_resume(), call qcom_ice_suspend(ice) if
>   qcom_ice_wait_bist_status() fails so both clocks are unwound.
>
> Codex was used to assist with drafting the patch and commit message;
> the changes were reviewed and verified by the author.
>
> Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>

[Severity: Low]
This fixes three pre-existing bugs in the ICE driver.  Should the commit
message include:

  Fixes: 2afbf43a4aec ("soc: qcom: Make the Qualcomm UFS/SDCC ICE a dedicat=
ed driver")
  Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE d=
river")
  Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clo=
ck for ICE")

> diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
> index e256595b9826f..ca41e444885c2 100644
> --- a/drivers/soc/qcom/ice.c
> +++ b/drivers/soc/qcom/ice.c

[ ... ]

> @@ -248,11 +246,13 @@ static int qcom_ice_wait_bist_status(struct qcom_ic=
e *ice)
>  	     QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
>  	     QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version))) {
>  		dev_err(ice->dev, "HWKM self-test error!\n");
> -		/*
> -		 * Too late to revoke use_hwkm here, as it was already
> -		 * propagated up the stack into the crypto capabilities.
> -		 */
> +		ice->hwkm_init_complete =3D false;
> +		return -EIO;
>  	}
> +
> +	if (ice->use_hwkm)
> +		ice->hwkm_init_complete =3D true;
> +
>  	return 0;
>  }

[Severity: Medium]
When qcom_ice_wait_bist_status() leaves ice->hwkm_init_complete false, can
qcom_ice_evict_key() still invalidate the wrong hardware keyslot?

Unlike qcom_ice_program_wrapped_key(), qcom_ice_evict_key() does not reject
calls when hwkm_init_complete is false and only uses it to gate slot
translation:

drivers/soc/qcom/ice.c:qcom_ice_evict_key() {
	if (ice->hwkm_init_complete)
		slot =3D translate_hwkm_slot(ice, slot);
	return qcom_scm_ice_invalidate_key(slot);
}

Both ufs_qcom_ice_enable() and sdhci_msm_ice_enable() ignore the return val=
ue
of qcom_ice_enable() (and blk_crypto_hw_enter() ignores pm_runtime_get_sync=
()
errors), so key eviction can still reach qcom_ice_evict_key() with use_hwkm
true and hwkm_init_complete false.  On HWKM v2, skipping
translate_hwkm_slot() passes logical slot N instead of 2*N to TrustZone,
leaving hardware slot 2*N programmed while invalidating an unrelated slot.

Should qcom_ice_evict_key() return an error when
ice->use_hwkm && !ice->hwkm_init_complete, matching
qcom_ice_program_wrapped_key()?

> @@ -260,6 +260,7 @@ static void qcom_ice_hwkm_init(struct qcom_ice *ice)
>  {
>  	u32 regval;
> =20
> +	ice->hwkm_init_complete =3D false;
>  	if (!ice->use_hwkm)
>  		return;

[Severity: High]
Can clearing ice->hwkm_init_complete at the start of qcom_ice_hwkm_init()
race with concurrent keyslot programming and eviction?

CPU0                                CPU1
cqhci_request()
  sdhci_msm_cqe_enable()
    qcom_ice_enable()
      qcom_ice_hwkm_init()
        hwkm_init_complete =3D false
                                    blk_crypto_get_keyslot() /
                                    blk_crypto_evict_key()
                                      blk_crypto_hw_enter()
                                        down_write(&profile->lock)
                                        qcom_ice_program_wrapped_key()
                                          !hwkm_init_complete  <-- -EINVAL
      qcom_ice_wait_bist_status()
        hwkm_init_complete =3D true

In sdhci-msm, cqhci_request() calls qcom_ice_enable() under mmc_claim_host()
while the device is runtime-active (for example after retuning or a non-CQE
request), without holding crypto_profile.lock.  Meanwhile,
blk_crypto_hw_enter() holds profile->lock without claiming the MMC host.

While qcom_ice_enable() performs its register writes and BIST poll, a
concurrent qcom_ice_program_wrapped_key() sees hwkm_init_complete =3D=3D fa=
lse
and fails encrypted I/O with -EINVAL.  A concurrent qcom_ice_evict_key()
skips HWKM v2 slot * 2 translation and invalidates the wrong hardware
keyslot.

[ ... ]

> @@ -324,10 +324,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
>  	err =3D clk_prepare_enable(ice->iface_clk);
>  	if (err) {
>  		dev_err(dev, "Failed to enable iface clock: %d\n", err);
> +		clk_disable_unprepare(ice->core_clk);
>  		return err;
>  	}
>  	qcom_ice_hwkm_init(ice);
> -	return qcom_ice_wait_bist_status(ice);
> +	err =3D qcom_ice_wait_bist_status(ice);
> +	if (err)
> +		qcom_ice_suspend(ice);
> +
> +	return err;
>  }
>  EXPORT_SYMBOL_GPL(qcom_ice_resume);

[Severity: Medium]
Can unwinding core_clk and iface_clk in qcom_ice_resume() without tracking
clock state cause unclocked MMIO accesses and clock enable-count underflows?

struct qcom_ice does not track whether its clocks are currently enabled, and
qcom_ice_suspend() unconditionally calls clk_disable_unprepare() on both
clocks.  When qcom_ice_resume() fails and leaves both clocks at count 0,
callers that ignore resume errors still proceed assuming ICE is clocked.

For example, ufshcd_err_handling_prepare() ignores the return value of
ufshcd_vops_resume() -> qcom_ice_resume(), and ufshcd_err_handler() then ru=
ns
ufshcd_reset_and_restore() -> ufs_qcom_ice_enable() -> qcom_ice_enable().
On SoCs where GCC_UFS_PHY_ICE_CORE_CLK is owned exclusively by the dedicated
ICE node (such as SM8650), qcom_ice_enable() then performs MMIO reads and
writes with the ICE clocks disabled, risking a bus fault or hang.

Paths that ignore resume failure before suspending or unbinding -- such as
ufshcd_wl_shutdown() calling qcom_ice_suspend() or sdhci_msm_remove() letti=
ng
devm_clk_disable_unprepare() run -- will also disable the already-disabled
clocks a second time and trigger clock framework WARN_ON underflows.
Tracking whether the ICE clocks are enabled in struct qcom_ice would let
qcom_ice_suspend(), qcom_ice_enable(), and teardown handle a failed resume
safely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-qcom-ice-r=
esume-fixes-v1-1-b0fc39959c10@foxmail.com?part=3D1
