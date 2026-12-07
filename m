Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638738;
	b=E/mfJS2ea4A+RUHe5oyImHPuG3ODEDoX5Ooj5zs/c+NId4iiTipC7+sbCgn2KGui95nx
	 PSXN2MW3goUyS1iy/0oba4BZNtyS/iZDqEmZiY3orQALkHkmaMVgX5dEvrATXCJiQ/mk0
	 lWjAKiw95AOLzbREJ3jx1pM/Twg42vicJr4gTVd2Pkw0o6gSLtjAEHB5JQZ447yCrJe4c
	 NTaeqgqTIJ/92syeIDnjjorChtgcMYJmNTUME/Xb5pNucWj7GwguIfNVCf+ahPaWnVSSf
	 KCAx39ZZX1ADE6kU+bf0PHPwaddsNv4OxK6BtiU/RW0SU4yAb8VP+OBo+i7iRon3rQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638738;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yKzOvZyqCkyjdU4OTiNO7lcl/bZMK/TqEkmRyM7qx3k=;
	b=rPpKcWxHQx84R/3JyjcDk3OMifrBHoytEXTmhpDBeL9R63J4xDfLJCMotsm7VQOYKzqS
	 to1l5CyLvl7pwsGYlpL8yu3tqNJk8VuoN/9CgS0BZQJxbwqFzbJvoyF2BrKslq1wQJCrx
	 rjpKs9W0U6E+Z+0aNxqNz4W5HfbGvkJzjYOjWEC/HQ6b8rzKlJO3GP5q2DpolR/cgd+Hw
	 R2/I53vgjtAMtYgIvY8UimJa4ruTUlpUrBi7PYiSZDuLe7xuhKybS51Gum6PDdR/UmtUo
	 F2z82n6KJk6I/8C875xe97LwgylGMav1cCkGGybDunBZuNN45EVF727IeY1IQ/gZluQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ri0Vjp/P";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FAD606A31D
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 10:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ri0Vjp/P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37441F0093B;
	Mon,  7 Dec 2026 10:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638738;
	bh=yKzOvZyqCkyjdU4OTiNO7lcl/bZMK/TqEkmRyM7qx3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ri0Vjp/Poww0kRd5oK1tNTHNwzhFte4tT9qOCpsoBmYdeLhugSsxIF9g1+MJtvlBf
	 T2kVZIDv79o+bqJ1nRO2EjtrYfKIV8qac7oQys8aXG7jzTpb2TyZPreF/lSFiTHh8z
	 /GboUJKUDeAkdPzTBt0eWd2VSEQg58dB3Zs1292SlTUoESDAOtgGFaqpAxAbXaD6Tf
	 NZ3yaXfvudpzWnVkDAkffdgrI3ritTGHD12vKGVM5EzeucRAHw/DK1HPUWzL8NWO8q
	 /MhQHY+okCy0lsrmI7r4IO3evryHaHPBsuMo5H7sIeynMAE+90o11gKrkakq2C3r3L
	 upsFxzQgnAu5g==
Message-ID: <sashiko-outbox-253783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 2/2] crypto: qce - split the crypto driver into core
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
In-Reply-To: <20261207-qce-fix-self-tests-v15-2-3724c40c8844@oss.qualcomm.com>
References: <20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com>
 <20261207-qce-fix-self-tests-v15-2-3724c40c8844@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:18:57 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: qce: unloading qce-core frees active qcrypto templates
  and device
- [Low] crypto: qce: stale CRYPTO_DEV_QCE Kconfig help mentions
  interconnect scaling
--

commit 2a198b59ae8a07dfe9a6c43a21ca4d961bf36c61
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

crypto: qce - split the crypto driver into core and crypto parts

This commit splits the Qualcomm Crypto Engine driver into a new core
platform driver in drivers/soc/qcom/qce-core.c that manages interconnect
scaling and registers auxiliary child devices, and converts the existing
qcrypto driver to an auxiliary bus driver.

> diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
> index f6b083ed284e5..162767ca709ee 100644
> --- a/drivers/crypto/Kconfig
> +++ b/drivers/crypto/Kconfig
> @@ -511,8 +511,10 @@ source "drivers/crypto/intel/Kconfig"
> =20
>  config CRYPTO_DEV_QCE
>  	tristate "Qualcomm crypto engine offloader"
> -	depends on ARCH_QCOM || COMPILE_TEST
> +	depends on QCOM_CRYPTO_CORE || COMPILE_TEST
>  	depends on HAS_IOMEM
> +	depends on PM
> +	select AUXILIARY_BUS
>  	help
>  	  This driver supports Qualcomm crypto engine offloader hardware. To
>  	  compile this driver as a module, choose M here. The module will be

[Severity: Low]
Should the CRYPTO_DEV_QCE help text also be updated to drop the mention of
interconnect bandwidth scaling?  Now that qce-core handles interconnects
under CONFIG_QCOM_CRYPTO_CORE, the note below this hunk still states that
qcrypto scales down the interconnect bandwidth by default.

[ ... ]

> diff --git a/drivers/soc/qcom/qce-core.c b/drivers/soc/qcom/qce-core.c
> new file mode 100644
> index 0000000000000..e69365466e6c9
> --- /dev/null
> +++ b/drivers/soc/qcom/qce-core.c

[ ... ]

> +static int qce_core_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	for (subdev =3D qce_core_aux_devs; *subdev; subdev++) {
> +		auxdev =3D __devm_auxiliary_device_create(dev, "qce", *subdev, NULL, 0=
);
> +		if (!auxdev)
> +			return -ENOMEM;
> +	}
> +
> +	return 0;
> +}

[Severity: High]
Can unloading qce-core while QCE crypto transforms are open cause a
use-after-free of qce_alg_template and qce_device?

Previously, qcrypto bound directly to the platform device and registered
its algorithms with cra_module =3D THIS_MODULE, so active transforms pinned
the module and made rmmod return -EBUSY.  After this split, qcrypto uses
no symbols from qce-core and the auxiliary bus does not take a module
reference on the parent driver, so qce-core's refcount stays at 0 even
while transforms are active.

Running rmmod qce-core destroys the auxiliary device via
auxiliary_device_destroy() and forcibly unbinds qce_crypto_driver.
qce_unregister_algs() then calls crypto_unregister_*() (hitting the
WARN_ON for active references without cra_destroy in
crypto_unregister_alg()) and immediately frees each qce_alg_template,
followed by devres freeing qce_device and its DMA buffers while live
transforms and in-flight DMA completion callbacks still reference them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qce-fix-se=
lf-tests-v15-0-3724c40c8844@oss.qualcomm.com?part=3D2
