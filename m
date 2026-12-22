Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922111;
	b=q4Al96wZLypl6BkskBqe9oogbGU+8ejDgQfitbCYpgca0OzZJo5O4LclIjt0hRV4zprO
	 PuddJdQLRdu6EXQKHo1+eylUpURAXQTPOQiTy0StYql18iAv704aGtnJjCiEvtfPtOXUm
	 E0bgOFi1RU/vMGcEzE9NosbCI9gWeF7Uj0xRhSgzMh1lcp6x7YnxIC0h+XmvKqOllJwM1
	 mvEiChusUfEBV9wuu2Ju6MpX2B2ESAwa4Zj9b2wzXv3m48IjfAjDvRauH22E6BJcj97iq
	 fd7y4dK1Mbo0C1P8RgIt8k+TLGJ0Ay0GGPNS1T9GchI7RQHMawwNpxtiyFxRTiJsvLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mUf5P8YWqF2snqZi0bZqEFNYTgHzEmFOki6xCwJqH44=;
	b=Rk3Q5JJ3rSZguoWNvDb/DODYya4CF55m8Wy5rfxbE8OWC4Fx6eclnFZf1ucUvUkuH8to
	 Zhmn43Ti9beZfX4DJnduk60V46AL2RmtnYK4rB7mQ0hgkPOhMlGkhjgIiDeFkTURwfbZv
	 HtNVLtsf4KztZEqfke9Lab0ZoAe1AyhjDCSRpUiw0AL2P+yGSIf4V8h9eehPCzgwygLhg
	 wkwvbBR6T/GbHwq6y+6gz42dVKqdgym7OJj70LJ6lOzyVkENTvZDuJEjz+G+2XxxQH22R
	 MXAWov5QZcChghOTpH8mnaV86QObLNByGb4mjdkGG4/jtPe+q8g2/kTfIhbn/IqSa3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5axMsnj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01716606A31A;
	Tue, 22 Dec 2026 06:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5axMsnj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F070C1F000D9;
	Tue, 22 Dec 2026 06:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922110;
	bh=mUf5P8YWqF2snqZi0bZqEFNYTgHzEmFOki6xCwJqH44=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L5axMsnjQceg4IUT5Nz7vGXtH5wPS+LoKhvCqdRRQoopdjG/te7LpggibDfWuKMjh
	 oToGZjhAmCzgyCC0ZdQ3ssqOSCWlv7QleA6un/EBo5bUyllBzx/PwwvXeLPdIdF3aZ
	 thcfKyDQ9EJ+C7CMV1MmU1R0k+7AXSCESbljLUuu9Xnc2KlBSoYnrMKyBx0wu65Mp2
	 hGF5riUm4iv6D1X8JulOqUp3uPiLHOA2cce/a/utr+idKipk18O2uK4MPEFEDJ9lBm
	 yqMqo1TJsVAxL31VFWpJWEToAcZ42Qbije/2bbnRXQnhXcF8sI5A5SKwRIHUZgiO02
	 HWb8xJtGDvkiw==
Message-ID: <sashiko-outbox-283890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] drivers: tee: Add tee_find_device() to check for
 a TEE dev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Harshal Dev" <harshal.dev@oss.qualcomm.com>, "Eric Biggers" <ebiggers@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, "Neeraj
 Soni" <neeraj.soni@oss.qualcomm.com>, "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>, "Sumit
 Garg" <sumit.garg@oss.qualcomm.com>, "Selvam Sathappan Periakaruppan" <selvam.periakaruppan@oss.qualcomm.com>, "Jens
 Wiklander" <jens.wiklander@oss.qualcomm.com>
Cc: "Basant Kumar" <basantk@qti.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org, op-tee@lists.trustedfirmware.org
In-Reply-To: <20261222-ice-migrate-tee-svc-v3-1-223c4c4d630b@oss.qualcomm.com>
References: <20261222-ice-migrate-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com>
 <20261222-ice-migrate-tee-svc-v3-1-223c4c4d630b@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 06:48:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] tee: tee_find_device() returns incomplete tee_device type in
  tee_drv.h
- [Medium] tee: tee_find_device() does not acquire tee_device_get()
  reference
- [Low] tee: tee_find_device() omits data parameter for match callback
--

commit 9ebdefbb1e3dce558b3b8b2607c9310cb95a5513
Author: Harshal Dev <harshal.dev@oss.qualcomm.com>

drivers: tee: Add tee_find_device() to check for a TEE dev

This commit adds and exports tee_find_device() to search the TEE class
for a device matching a caller-provided predicate.

> diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
> index 1aac50c7c1de7..e28eb22b4d494 100644
> --- a/drivers/tee/tee_core.c
> +++ b/drivers/tee/tee_core.c
> @@ -1354,6 +1354,24 @@ tee_client_open_context(struct tee_context *start,
>  }
>  EXPORT_SYMBOL_GPL(tee_client_open_context);
> =20
> +struct tee_device *tee_find_device(int (*match)(struct tee_ioctl_version=
_data *,
> +						const void *))
> +{
> +	struct tee_ioctl_version_data v;
> +	struct match_dev_data match_data =3D { &v, NULL, match };

[Severity: Low]
Should tee_find_device() also take a const void *data argument to pass to
match()?

It uses the same two-argument match callback signature as
tee_client_open_context(), yet hardcodes NULL in match_data and does not
document that the second argument is always NULL.  Accepting const void *da=
ta
would keep the two APIs consistent and let callers pass match criteria.

> +	struct device *dev;
> +
> +	if (!match)
> +		return NULL;
> +
> +	dev =3D class_find_device(&tee_class, NULL, &match_data, match_dev);
> +	if (!dev)
> +		return NULL;
> +
> +	return container_of(dev, struct tee_device, dev);
> +}

[Severity: Medium]
Can tee_find_device() return a device that is concurrently being
unregistered, leaving its driver state freed?

class_find_device() only takes a reference on teedev->dev, which defers
kfree(teedev).  Device liveness is synchronized via tee_device_get() and
teedev->c_no_users instead, so tee_device_unregister() can finish and let
the backend driver free driver_data while a caller holds the pointer:

CPU0                              CPU1
tee_find_device()
  class_find_device(...)
                                  tee_device_unregister()
                                    cdev_device_del(...)
                                    tee_device_put(teedev)
                                    wait_for_completion(&c_no_users)
                                    teedev->pool =3D NULL
                                  tstee_remove()
                                    kfree(tstee)
  return teedev  <-- desc/pool NULL, driver_data freed

Any caller reading teedev->desc, teedev->pool, or driver_data then hits a
NULL pointer dereference or use-after-free.  Taking tee_device_get() and
skipping unregistering devices like tee_client_open_context(), or dropping
the reference internally and returning a bool, would close this window.

> diff --git a/include/linux/tee_drv.h b/include/linux/tee_drv.h
> index f3c5e106d853e..f592c07b7894c 100644
> --- a/include/linux/tee_drv.h
> +++ b/include/linux/tee_drv.h
> @@ -215,6 +215,23 @@ tee_client_open_context(struct tee_context *start,
>  				     const void *),
>  			const void *data, struct tee_ioctl_version_data *vers);
> =20
> +/**
> + * tee_find_device() - Find a TEE device matching a predicate
> + * @match: function to check TEE device version/capabilities
> + *
> + * This function searches the TEE class and returns the first TEE device=
 for
> + * which @match() returns true.
> + *
> + * On success, the returned device has an active reference from
> + * class_find_device(). The caller must drop that reference with
> + * put_device(&teedev->dev) when the device is no longer needed.
> + *
> + * Returns a pointer to a matching struct tee_device, or %NULL if none is
> + * found.
> + */
> +struct tee_device *
> +tee_find_device(int (*match)(struct tee_ioctl_version_data *, const void=
 *));

[Severity: Medium]
Can a TEE client driver compile put_device(&teedev->dev) when including
only include/linux/tee_drv.h?

include/linux/tee_drv.h only forward-declares struct tee_device, while the
full definition lives in the internal provider header
include/linux/tee_core.h.  Because no release helper is exported in
tee_drv.h, client callers are forced to include tee_core.h.

Including tee_core.h breaks the client/provider header boundary and
exposes tee_device_put(), which decrements teedev->num_users instead of
the struct device refcount from class_find_device() and corrupts num_users
if called by mistake.

Returning a bool after calling put_device() internally, or exporting a
paired put helper in tee_drv.h, would keep struct tee_device opaque.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ice-migrat=
e-tee-svc-v3-0-223c4c4d630b@oss.qualcomm.com?part=3D1
