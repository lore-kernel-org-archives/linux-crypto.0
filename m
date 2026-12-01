Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142428;
	b=fQPcUESolH5IYM4Ikkl1Gl/dDH0CWpDOpE9yIO/cF6OI9SK83U+JX5hnwLyw1vZC0V+z
	 SeHcrQA7klPa/SecF5o9bAIBYiY/S1qcI8ew7hGfSGjGlWgGGoMWsl4xQfFzBzTAeJeyd
	 WCKKsqJ+deO4pt7lSHPcagyYGo1AXiHD/gdDeHVfwRANa3AdpB/REZy3HWmNYedwdL2Bh
	 q/gjwrtesxiaDOxtT/3CYkw78THSyGD2fMliEcy/Rh/qEA+26DJiTUbaReg78GzEOlo2W
	 +QxT417Xu34nrLlGdmW5FvnWB6N1veEfzqiNThXsKgVKpREnECad6aVdywJxpCmuRZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NUsE+3ZQURdt1aqSKhcdsXqM+6lTB0PpMcnHZvffSnk=;
	b=4wRxACAJam8fRhgmywD6TrZsEIwox59rlztv1v9XBCb9cyq2i0hRNZ0b4w7Illo8+Cxa
	 Gp2sPtx7VXUl+z+WhJg4yGlmZHuEGDwSVEV1KkfuwiuffwyxDdbdU30FReEAj9Yam2/fO
	 AAqyB+gcDwsdQzX5GMh1XYkmkoOHgOnz97pquPbdkY/Rbza7n8vJRBYE3M1WQvTh9X5St
	 KGldFPXkbxOyljNpGw3hIBr6OhuXfxm7ZLmfurKNjNczHOCtbBQuGGo9lTwsQcwwcR/wy
	 nOVSjTi5YCiUyIGCMLOrJRk9UeqhR/OrXI1e2kts5qmOpWyrgm3ZYgd6sapAEoa/fMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inuZDBNQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D74606A331
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 16:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inuZDBNQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60AE11F00897;
	Tue,  1 Dec 2026 16:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142428;
	bh=NUsE+3ZQURdt1aqSKhcdsXqM+6lTB0PpMcnHZvffSnk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=inuZDBNQEjQ/1dJRo/HCIu5MQEiLzS82oe73SqcxIkM6BoxUPLcIxom2IVQqIwJ1j
	 h1//DsHurO9zjtOCeq18gNjIEmgIP2Ot18Om5oCK+Goj4ias5jIwNlsEHsKYCOZFlT
	 c3ilJUnf3sHAswMt2K+73I0lpCKHIfMAtmJ0hbkXKZA0t9dPPO3a6On5nU7X3GLemY
	 tL63Gg4XR5qd0Szur7w1jpQavbY6djYV5RmpC/CZMLcpgv5GgccD0iw22lAhFvBH28
	 wKC3/qG3s7k3RxqX+jg1Rm5qHOEZUTaoyKo8EwdeQrMkXFNMO/6WP1YId0CrGfsZCo
	 86G1PkTa9hROQ==
Message-ID: <sashiko-outbox-243705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 2/2] crypto: qce - split the crypto driver into core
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
In-Reply-To: <20261201-qce-fix-self-tests-v14-2-7323f051aa50@oss.qualcomm.com>
References: <20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com>
 <20261201-qce-fix-self-tests-v14-2-7323f051aa50@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 16:27:06 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: qce: missing QCOM_CRYPTO_CORE dependency and stale
  Kconfig help
--

commit b37984a6ef85715b408c0ae31d1de0c37570e2ec
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

crypto: qce - split the crypto driver into core and crypto parts

This commit splits the Qualcomm Crypto Engine driver into a core platform
driver in drivers/soc/qcom/qce-core.c that manages interconnect bandwidth
voting via runtime PM and creates the "qce.crypto" auxiliary device, and
converts drivers/crypto/qce to an auxiliary driver.

> diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
> index f6b083ed284e5..e2bbdc60ee7a5 100644
> --- a/drivers/crypto/Kconfig
> +++ b/drivers/crypto/Kconfig
> @@ -513,6 +513,8 @@ config CRYPTO_DEV_QCE
>  	tristate "Qualcomm crypto engine offloader"
>  	depends on ARCH_QCOM || COMPILE_TEST
>  	depends on HAS_IOMEM
> +	depends on PM
> +	select AUXILIARY_BUS
>  	help
>  	  This driver supports Qualcomm crypto engine offloader hardware. To
>  	  compile this driver as a module, choose M here. The module will be

[Severity: Low]
Should CRYPTO_DEV_QCE depend on QCOM_CRYPTO_CORE (or QCOM_CRYPTO_CORE ||
COMPILE_TEST)?  Without QCOM_CRYPTO_CORE enabled, nothing binds to the QCE
devicetree node or creates the "qce.crypto" auxiliary device, so qcrypto
loads but can never bind to any device.

Also, the help text below still says that by default qcrypto will "scale
down the interconnect bandwidth", which is now handled by qce-core.c
instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-qce-fix-se=
lf-tests-v14-0-7323f051aa50@oss.qualcomm.com?part=3D2
