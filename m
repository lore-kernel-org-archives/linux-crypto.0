Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928254;
	b=VSGyrW/KvH+jdgiRYuqnNqTPVZHwjfsZLE5C8wMA03tncNxByGZNYhSpErzuteK/eDNR
	 DCmU7vbBp8N43k7MsD4mg2EBKqGMZqKoGzM8CXGwSlsdpod+I44m03m5H3w9xAY5yIXlz
	 TQWRMeca5kxCSUTJopS1HTL47IclwJcZ75XHz2nLaEv6jCN6V4CWf+vqRcWG5o4Bsm+AE
	 684u9q3GgeJmm61IwGWfuBAu7wedTPMHjnr6JuuF3oOzORZLq5xf8ckUHcU9i2UV8du2X
	 MTldz2NHtvPZpSx1HWkIIKk2nge1BNlcevcUknGOgCumdOYmmDXLITh6OXdLfoZjWew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dxPRHQEwsT6vzQHQ7o9zpLY5N75+Z4siTEYlSQWYePo=;
	b=cmkQg8BJazpg2HLSRou3et47I0Oyen3fwMD6cJadnHtEMdFtJOUXwh+UMmCPgXg/fAL2
	 Dy4Za/CW2TTTYWL36z5If+SsnfmKCCNQF6hFm8TVGz4AC7UH4PuQx94JlIyytcD2QzX2I
	 z17zjofWlJBp/0/K4mDfFD/b+vh4K4OOQjyw9NqHgNTtdOdy8YSCrsGs+1aMqzKyFd6T5
	 0WW1du3N18uQ7w2VDC3IJl55Q+4SMRTSVwgzoZEZm77CJaCI5gIb9kHixruYZv+UQzjHB
	 Fy2j9hO5EGX0+qjuOA5YF4bxg2qJC/fXtxijTKeN9n6HFn/aikPrTFlLznZd1ZBrZiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLn16iKU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75E2606A33D;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLn16iKU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628571F000DB;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=dxPRHQEwsT6vzQHQ7o9zpLY5N75+Z4siTEYlSQWYePo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CLn16iKUfAwG528MnyBajeiQr9kLo9bOp3rhS7waOqs57cAopzoPNUiwzfHcdEHn0
	 w1ZfikQxw9/r33RWM2ymZEF8nYV3+r8Pnrm4vIzTcX7Q2vLRqePEtnoXVVUevnPeMQ
	 tP60IA6tr9IdiDTdEMEwrDRblHr3ZVYrExBOMkdJgcN90RqZ0cmtBdeSLRG3f/XZgy
	 TsEXefR6JNfL0Z5kQai5Kzswn2M5avk+vlOzNeDfk7MWMySOn3AIBM9yeG0QRY5Gtg
	 xH5o/2fYgU9r736yLwJAylgejWquU/wRAL12SYo68/wCKOxn/OMCnxddwA6txPcN51
	 3l1e16dJ+nySA==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Thara Gopinath <thara.gopinath@gmail.com>, 
	Jassi Brar <jassisinghbrar@gmail.com>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	linux-crypto@vger.kernel.org, Zhang Rui <rui.zhang@intel.com>, Frank Li <Frank.Li@kernel.org>, 
	Will Deacon <will@kernel.org>, Amit Kucheria <amitk@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
	Guru Das Srinagesh <linux@gurudas.dev>, Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Robert Marko <robimarko@gmail.com>, 
	Georgi Djakov <djakov@kernel.org>, dmaengine@vger.kernel.org, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Robin Murphy <robin.murphy@arm.com>, 
	linux-phy@lists.infradead.org, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-mmc@vger.kernel.org, 
	Herbert Xu <herbert@gondor.apana.org.au>, Conor Dooley <conor+dt@kernel.org>, linux-usb@vger.kernel.org, 
	Lukasz Luba <lukasz.luba@arm.com>, linux-pm@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v4 06/21] dt-bindings: arm-smmu: document the support on
 Camano
Message-ID: <20261222-legendary-spiffy-eel-72c9de@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-6-69333fbc3230@inferno0230.in>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-6-69333fbc3230@inferno0230.in>


On Tue, 22 Dec 2026 03:58:06 +0000, Aditya Choudhury wrote:
> Add the compatible string for the APPS SMMU (MMU-500) present on the
> Qualcomm Camano SoC.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




