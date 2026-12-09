Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829606;
	b=LFZ0nQSvUGlBVgqCOCiA0D4jEhFt4g0ZNzUxlkahnhUC+7mGpUcdmbQQuRey2Xo6sfui
	 tLC6HUD0F6BxtZdeBCByVefzL7pyaSq6Y/K2D3JjrkOJM7UsAiPkoLuVcTvg4/hz9loG+
	 KND2vQSJZum3j4l47R5HWaDBH1PDwOE2a8DC4olgo1PDnTfflMwfiulYpXafqeK+4RjS4
	 CBuZk7J43j7zqTQ039n7aoYyR/E1PZjbw3L8BotovvA8Cl3w9U2VSdGZkAAAkAchh7wnK
	 0pqRJdBmfbwR4AW+AHkQhf5DXOX5k5O1I3b70XuN0Ef1BSYR+7Pi3kkOk8ZHwctODPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=18GinaWLjp64u/F5hhWuUXCfWGFHK9dvSlTxibsRfuU=;
	b=RsKNstZnSqSnKMwH1XP2bkq6mj/PSYkuFskC/xcUZoocnAbaXRtOLVjPNEGWbD1YXmTm
	 yPozvRsXJkXh4juN+r7hiTqiORO+QvSmWF6tr8TncCs7ZrSiL4QZTT24db2Bm01fDa07E
	 ghz7Zt00t/7pFu1cdU3gNtdVIJFgDR24s2lSJlDE2R3Z67GHJyZN760iOrabqNSdFYiRm
	 L5iuehMFWgtAU/WmKipb+LN2eonzHhjAoORgWA6QaXg+A1kAddWObdnGnjTBbqSav8oXK
	 O0v41V66IQ2ZbC4X1/bbhYGBQ/xQHI4D4sst5mSc3GF1vlMokf52p2MbFHnjdEkYcpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZHcuYhV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D187606A32F;
	Wed,  9 Dec 2026 15:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZHcuYhV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F6D1F00A04;
	Wed,  9 Dec 2026 15:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829606;
	bh=18GinaWLjp64u/F5hhWuUXCfWGFHK9dvSlTxibsRfuU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RZHcuYhVdXImsEnr1H407JQfXVmedO1AmhHkw0svlPi9crMjDums0vRBbPIwLLGLv
	 vNuUDRL3KCgtOKAalnE4EtPSPumk8+dHbNiz9tQmQsfk9kv4SH1goFF2UsDOtyeJQN
	 koqSsonTbFXhWQc4Rycig5dR2kb7RRMP6DekF/3WmIw1TVfkw/0bASg+uoh5Vnkx7T
	 UR9lvHnQUErYXs4pzZ0ZS46RVCHuu+jtoinjT4Mmd1JaoK+FIoKSPWGyH5DxMvrbUr
	 YKFsAUptfIgA15TFlI9T5x6mu2fUJUe5WIVHOSXqx6LL9/4zeg42++igKC3OuAP9mR
	 qYdowLZ7fEz9A==
Message-ID: <sashiko-outbox-259027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 08/11] crypto: qce - Use existing devres APIs in
 devm_qce_dma_request()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Vinod
 Koul" <vkoul@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Thara
 Gopinath" <thara.gopinath@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Udit Tiwari" <quic_utiwari@quicinc.com>, "Md
 Sadre Alam" <mdalam@qti.qualcomm.com>, "Dmitry Baryshkov" <lumag@kernel.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Stephan Gerhold" <stephan.gerhold@linaro.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Mukesh Kumar Savaliya" <mukesh.savaliya@oss.qualcomm.com>, "Kuldeep
 Singh" <kuldeep.singh@oss.qualcomm.com>, "Konrad Dybcio" <konradybcio@kernel.org>, "Peter
 Ujfalusi" <peter.ujfalusi@gmail.com>, "Michal Simek" <michal.simek@amd.com>, "Frank
 Li" <Frank.Li@kernel.org>, "Andy Gross" <agross@codeaurora.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-crypto@vger.kernel.org, brgl@kernel.org, "Bartosz
 Golaszewski" <bartosz.golaszewski@linaro.org>, "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-8-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-8-06fa78ed43f7@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 15:20:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: qce: commit message names nonexistent
  devm_dma_alloc_chan()
--

commit edb71525e49b4eb243ad9af8e950d1aa8a1e89a3
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

crypto: qce - Use existing devres APIs in devm_qce_dma_request()

This commit converts devm_qce_dma_request() to use devm_kmalloc() and
devm_dma_request_chan(), removing the custom devres release callback and
error cleanup labels.

> Switch to devm_kmalloc() and devm_dma_alloc_chan() in
> devm_qce_dma_request().

[Severity: Low]
The commit message refers to devm_dma_alloc_chan(), which does not exist;
devm_qce_dma_request() actually calls devm_dma_request_chan().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-qce-c=
md-descr-v25-0-06fa78ed43f7@oss.qualcomm.com?part=3D8
