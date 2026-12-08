Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726248;
	b=4MVPO7nz7DwF2gD1KLy6dosC8IOAWipMaPsu7dJU0V4hECPejnzzqymFGBKchpM0Occv
	 W9vkjoZ9zyoMefTDHev8dutJgQP/NlD2aeyj/AEf4EEzlMpDeK3WKX9015L0uj3goqUtu
	 9uJ9HK0Pxx1+SGMBU6eCRs16RmCv72KO4AJ4sk3zJiS6Dabbx5tIAIsFNzlhQoeROW2j7
	 4UXlF+ZOI7ytw2Evi0FXw4L6uM6SWnutHvNxmkKKb2WttX9x3W+Al8uL/XRGsBv293Wvi
	 FBByiCexi0RFey+pU/0Ht4ZLInfY8VUwpGJWE5TNpXgxykCgCHZrYjHBSLXjCOe7CZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zMHX8Dygt0DwXdS/QWbajqc6F8a+dDElWg0YqzcRNVE=;
	b=jcQrhliKZZpqi3+hm0XXj9JF9ICSCGgIcL3EvZ18m3feutgpTloXUoCTEgBFHhYF/Ez1
	 +yXKz18Izg726NUE6806jb/x1aI8VbmztVsRPogNyTdQP0NQKCnz7+iNmbgavW3TBx4ND
	 Bn0q4k7Re/raYU9jtvtOB2FR1RSztv4CtlJN5W3xsjWkcaK257qbAnFdz31PCMy+Gdnem
	 /6YnlV/e2KDgPeX0eJFakq0KV3KbPXmJBI/aUYcX/GAYPUUPNMjBPuCdqvGncVhE1KaQF
	 PYpQkFHNFrLucJsPcl07aX2R0NLgKfqZwzmqhSAHdm+LofEEoKTkrB8/qXTStP6XszQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/mrocGq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913FC606A31D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 10:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/mrocGq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 987731F00936;
	Tue,  8 Dec 2026 10:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726248;
	bh=zMHX8Dygt0DwXdS/QWbajqc6F8a+dDElWg0YqzcRNVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F/mrocGqfxpS3enwPGU+VZyu+gig3agwmQqDDHWYwAHKZ70xmBn0WTYpO4rL0QzHy
	 0gtNo/bHZRUjVSoE+2wbvm2e3VAQ7Hv4piphuyWT3yxx3/cxnIKtYln0Ttp7kKpdjo
	 yGjRbY4h9xCAOuVlO/FSTJXoqslHAmEPptx2t82AussB5VhKyFQFZWX1l22FF+viJk
	 t7S9BUNzFG7OaRTt94PamIOaiVVseZXBktocgIkhxOoXAcKfHi7qu9LR5IAhSW6vfg
	 gD2loRZfT8PqEfDVZr+uUtSULSCGLIoIoIQHxWa0QXb926evuM0hvSGKrBg9Xe23Ao
	 3zgVkNQKqT/hQ==
Message-ID: <sashiko-outbox-256207@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 2/2] crypto: qce - split the crypto driver into core
 and crypto parts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Thara
 Gopinath" <thara.gopinath@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Eneas
 U de Queiroz" <cotequeiroz@gmail.com>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Demi Marie Obenour" <demiobenour@gmail.com>, "Bjorn
 Andersson" <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Russell
 King" <linux@armlinux.org.uk>, "Abel Vesa" <abelvesa@kernel.org>, "Udit
 Tiwari" <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, brgl@kernel.org, "Jesse Casco" <jesse.casco@gmail.com>, "Pankaj
 Patil" <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261208-qce-fix-self-tests-v16-2-e3e69a35148c@oss.qualcomm.com>
References: <20261208-qce-fix-self-tests-v16-0-e3e69a35148c@oss.qualcomm.com>
 <20261208-qce-fix-self-tests-v16-2-e3e69a35148c@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 10:37:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: qcom: qce-core: IOMMU domain released before auxiliary
  child destroy
--

commit 5673381f8fc168da59244f632dae11661d74d1a7
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

crypto: qce - split the crypto driver into core and crypto parts

This commit splits the Qualcomm Crypto Engine driver into a platform core
driver that manages the interconnect and runtime PM, and a crypto auxiliary
driver for the crypto algorithms.

> diff --git a/drivers/soc/qcom/qce-core.c b/drivers/soc/qcom/qce-core.c
> new file mode 100644
> index 0000000000000..e69365466e6c9
> --- /dev/null
> +++ b/drivers/soc/qcom/qce-core.c
> @@ -0,0 +1,91 @@
[ ... ]
> +	for (subdev =3D qce_core_aux_devs; *subdev; subdev++) {
> +		auxdev =3D __devm_auxiliary_device_create(dev, "qce", *subdev, NULL, 0=
);
> +		if (!auxdev)
> +			return -ENOMEM;
> +	}

[Severity: Medium]
Can __devm_auxiliary_device_create() leave the qce.crypto child performing
DMA after the parent's IOMMU default domain is released?

qce_crypto_probe() uses dev->parent as qce->dma_dev for dma_map_sg() and
dma_unmap_sg().  Because qce_core_driver has no .remove() callback, unbind
runs platform_dma_cleanup() before devres_release_all() destroys the child:

CPU0 (sysfs unbind)               CPU1 (sysfs / crypto)
__device_release_driver(parent)
  device_remove(parent) [no-op]
  platform_dma_cleanup(parent)
    iommu_device_unuse_default_domain()
                                  iommu_group_store_type()
                                    reconfigures IOMMU domain
                                  qce_*_async_req_handle()
                                    dma_map_sg(qce->dma_dev, ...)
                                      <-- IOMMU fault / DMA corruption
  device_unbind_cleanup(parent)
    devres_release_all()
      auxiliary_device_destroy()

iommu_group_store_type() only locks group->mutex and checks group->owner_cn=
t,
not device_lock(parent).  Once platform_dma_cleanup() drops owner_cnt to
zero, a concurrent IOMMU domain change can reconfigure or tear down the
parent's domain while qce.crypto is still bound and issuing DMA.

Destroying the auxiliary devices in a qce_core_driver .remove() callback
ensures qce.crypto is unbound before platform_dma_cleanup() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-qce-fix-se=
lf-tests-v16-0-e3e69a35148c@oss.qualcomm.com?part=3D2
