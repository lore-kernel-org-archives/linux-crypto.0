Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928254;
	b=enyQAQ2A1WA/DMV+c5gdqdAKwhILI1O9vhQPXCwh5+85p+P1CsXmSX2hdOYSltpueDfQ
	 mmz+/FEswWNpYf4KZxTnZRfEQkAzD7h1hC6/UApE+kPsUeloJthrERJQuESVnDJk8fD5K
	 PTO3viHW984Anl2u1Lfd86LXJTruUaLPAcG3y694JxgsrGJ92FYBZdCSDitNcaXOUHA/g
	 uw3upOM5lEIqx71OaFw15rG8fHauEHT1OqPlwSKQl7sFuCvPQDbzLv1kXNFdZ7oAyLh+O
	 O4cadYyATk4e4YUwv63e5cXM+C8zHzyW5OfkyLvr59RxJH13ZvDYNNixz23mDd+/zoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928254;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EydnetV1yqIihsasFJcMUzoqKm/ALEgw4PPa197kKno=;
	b=Knqk53msjobrwWUA4T9yPFE1C5GpcC0uNANmj2K8ieH6LlQuMX9hp3FYYFQydL6W+bZZ
	 IK1M7iUiuoxMEPmG3e7a9/t1iVJnBv3RbyJhSSquDibJoGKyNVCvhIUc/0V5NvezuybuX
	 bbAkYWjTXilafJNMRd/4gJXVmpVLy4NpbZSIh9uvk0kHMwhoosQyXktnv1Fk6FOl3M58i
	 aKPQ+eiOxj4TNn/XV/TmKt0snTw6eTQwTaqn+bPIVqc6iAmeOSlRQk8WhaVBEnMxzyVJ+
	 fX1Fy/95d4ilLhaZeNv+mDfHkE9yMHkxXIgwDQm8IaSK1SPvIswn0ZoOOEW1tLRJc1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhjTm2Sl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EB0606A33F;
	Tue, 22 Dec 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhjTm2Sl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 667361F000DE;
	Tue, 22 Dec 2026 08:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928254;
	bh=EydnetV1yqIihsasFJcMUzoqKm/ALEgw4PPa197kKno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OhjTm2SlxfvpqJ4jdF16c3zpb+jfYPs8zNJJJzFcpN84q9BS3b7L0Bbi5Kus9AgZO
	 sKr50DTcD+f7g604IKOK8Z7x6Q7RC2X8wwf/Zj6mGkKOTm0Ty5bJk1kflbg+kIHPga
	 fWCP8R2hptdDRSuf8B6i+f3ivSnzJBzhzbrx4yze/AisuzznqG7b6QPQaC6SaEh4F0
	 1VUXCUwWulX2cQxurGw3VrsG9dFm98XuOAApLEYjEgQp0Z9rIhtXnVRz2+8s0eEfRA
	 GDcAJ6H4PI3devXuV9T+e3/EYhU9I1ExqwhtY/D1qLEcSB/dT+0v1wyKBjXvaEsxOc
	 QdSUJO1RPsd2A==
Date: Tue, 22 Dec 2026 09:30:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: linux-usb@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, linux-phy@lists.infradead.org, iommu@lists.linux.dev, 
	Bjorn Andersson <andersson@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, linux-arm-kernel@lists.infradead.org, 
	Vinod Koul <vkoul@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Will Deacon <will@kernel.org>, Guru Das Srinagesh <linux@gurudas.dev>, 
	linux-crypto@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Robert Marko <robimarko@gmail.com>, 
	Frank Li <Frank.Li@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, devicetree@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	dmaengine@vger.kernel.org, Wesley Cheng <quic_wcheng@quicinc.com>, 
	"David S. Miller" <davem@davemloft.net>, Georgi Djakov <djakov@kernel.org>, Radu Rendec <radu@rendec.net>, 
	linux-mmc@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
	Thomas Gleixner <tglx@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Abel Vesa <abelvesa@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Ulf Hansson <ulfh@kernel.org>, linux-pm@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>
Subject: Re: [PATCH v4 15/21] dt-bindings: dma: qcom,gpi: document the Camano
 GPI DMA Engine
Message-ID: <20261222-stereotyped-native-zebra-548d66@quoll>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-15-69333fbc3230@inferno0230.in>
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
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-15-69333fbc3230@inferno0230.in>


On Tue, 22 Dec 2026 03:58:15 +0000, Aditya Choudhury wrote:
> Document the GPI DMA Engine on the Camano SoC.
> 
> It is fully compatible with the GPI DMA engine found on SM6350,
> thus using qcom,sm6350-gpi-dma as fallback compatible.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




