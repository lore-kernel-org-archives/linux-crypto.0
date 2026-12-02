Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200585;
	b=IQ9kD7Th28m7Dmy4Jh3YYCtdN2ho9Xva0/CCL7g3j9F0gg8wg5oG1M9m2dr2gpP7od4R
	 1HMP1hlLKP0/IS1sR1INDdhAiJ0PIooL4pUdC1iiFQwvynZpDdoHPyRHgz93sPAca/nAb
	 LRAs75y27LV8bLZpG82c17NnCnrqbNGwtOw0QR8KyoDwQFXCkZtTBiofYTUbGN2/+XLs+
	 NsvQkUIvhJKAttZ9RdM+WxXe/z8d4cFkrsKIVbLre/bCTQnTPSUblOcqfmeP45gxz3Tj/
	 3QxWJGlQ5Zpyg88NFe5bvK9/gJxsFiYcDTKYQ0XH77R2Tn6pMTf8Yi+a+2n3L1FI70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200585;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lfTyhHQ4M8RdQSYMnzWMg0iVi2PHO637eLRzi4xiRGM=;
	b=eWXjdWH6wxK1D+myEfD4KSBkObbAijC0dOFKe8v20sxJNqXiWGpgYOoUuhEjAmQhbCPa
	 Pn7z6ZRMxDFQnYSSf3nK48nN+nYTKctN1Z/q1P8/UnVl2kw8XWNomol3esAoKY7eNbpBC
	 Uu2D2EDoE5EQ3JxDcDWM8KrHYtplFhulPEnhG6erN41zRkKIyad81Dvzb6n4zzu7Qhrqe
	 4pVdwg2XeRTZoYNYG0+r9fiXaWZX24WIB/83c4Mw89sdQiCFpk4gTu/mjiAuQhLP3+bdp
	 jaeUEbVTgVTy5rqy7R7aLxUKYrKvq59wNCaIIRa4/GQzD2CvfhXEx5gb7y1diq9+92Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HH+08ELx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 067CF606A31A;
	Wed,  2 Dec 2026 08:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HH+08ELx
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5A8C71F0089F;
	Wed,  2 Dec 2026 08:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200584;
	bh=lfTyhHQ4M8RdQSYMnzWMg0iVi2PHO637eLRzi4xiRGM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HH+08ELx1OeN0H4xoSQyXoyGqkGYpNhmNNLHeWcsCB25utQiG77/CxGN5cSTCWcNx
	 RqVGWX1b/OMw8MifVdAj1k2Oj+vW3NEDuSJh0CkjM7m9qmOrLTkXrXIyBAYQFkivSv
	 y86U4OJBvZ3UlDEuu6YisKmLM49NUGOWA2zcDwr5BigrLLyDuefD58Waa5X0I55lex
	 sDHWTpw52AmegKDGxhakiBk6J1AXQbaSWxEnA29XEpV1Kp33/6bdwVUvyCcvGUH0s9
	 ZBRbmwr5vgD8DiuUaOE2nlO/TDDbjBpUGeCSHaGC68bGGBVSNrYf3B/19C/pBLmVmh
	 b2svV+Mbm1tzg==
Date: Wed, 2 Dec 2026 09:36:20 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Thara Gopinath <thara.gopinath@gmail.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Stanimir Varbanov <svarbanov@mm-sol.com>, 
	Eneas U de Queiroz <cotequeiroz@gmail.com>, Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, 
	Eric Biggers <ebiggers@kernel.org>, Demi Marie Obenour <demiobenour@gmail.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>, 
	Udit Tiwari <udit.tiwari@oss.qualcomm.com>, linux-crypto@vger.kernel.org, 
	Jesse Casco <jesse.casco@gmail.com>, Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Subject: Re: [PATCH v14 2/2] crypto: qce - split the crypto driver into core
 and crypto parts
Message-ID: <ymnzpzb7ckkjyv522krgcy5kzdczmqp663cofglock237hugjh@e6vl7o7x33ps>
References: <20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com>
 <20261201-qce-fix-self-tests-v14-2-7323f051aa50@oss.qualcomm.com>
 <sashiko-outbox-243705@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-243705@kernel.org>

On Tue, Dec 01, 2026 at 04:27:06PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] crypto: qce: missing QCOM_CRYPTO_CORE dependency and stale
>   Kconfig help
> --
> 
> commit b37984a6ef85715b408c0ae31d1de0c37570e2ec
> Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> 
> crypto: qce - split the crypto driver into core and crypto parts
> 
> This commit splits the Qualcomm Crypto Engine driver into a core platform
> driver in drivers/soc/qcom/qce-core.c that manages interconnect bandwidth
> voting via runtime PM and creates the "qce.crypto" auxiliary device, and
> converts drivers/crypto/qce to an auxiliary driver.
> 
> > diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
> > index f6b083ed284e5..e2bbdc60ee7a5 100644
> > --- a/drivers/crypto/Kconfig
> > +++ b/drivers/crypto/Kconfig
> > @@ -513,6 +513,8 @@ config CRYPTO_DEV_QCE
> >  	tristate "Qualcomm crypto engine offloader"
> >  	depends on ARCH_QCOM || COMPILE_TEST
> >  	depends on HAS_IOMEM
> > +	depends on PM
> > +	select AUXILIARY_BUS
> >  	help
> >  	  This driver supports Qualcomm crypto engine offloader hardware. To
> >  	  compile this driver as a module, choose M here. The module will be
> 
> [Severity: Low]
> Should CRYPTO_DEV_QCE depend on QCOM_CRYPTO_CORE (or QCOM_CRYPTO_CORE ||
> COMPILE_TEST)?  Without QCOM_CRYPTO_CORE enabled, nothing binds to the QCE
> devicetree node or creates the "qce.crypto" auxiliary device, so qcrypto
> loads but can never bind to any device.
> 
> Also, the help text below still says that by default qcrypto will "scale
> down the interconnect bandwidth", which is now handled by qce-core.c
> instead.
>

Ah, damn you Sashiko! But yes, it does make sense.

Bartosz
