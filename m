Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597260;
	b=YjebNIIP6Q3hNR/M+GGRGHFf80somFN7iDjt2nihOBXjBvqxxloL1z//Xf34zCkAEbwa
	 mBOOZmRT7d4zogrD1dlQE8GZJPSxG0Xv0pQFL9H+V8V7fKMgk5Iugg59imPhGIXr2xCDW
	 0YDM4XlTiv3KaHe3KNTfWp4noGXRCP7ysHJGyHsC/254wTNs1jl9/+xELUdQMmqYgTWgV
	 Ln9F+9SXXMCJh+sbZfpU3cjS7I2fTz/O5p1vU6NyGYwJsV6PHxm9yMsdT/0HU2uDe7wla
	 8v9IbG7DHfIFF7hsZPOxE9YxXdmCIazNL4UxSGGuvbkzieCbRxC35hsHQmO92HL+Drg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N6OaQBNsrwT6rSjf3180qgRtULAuHhfeNS3GVJFtDwA=;
	b=TcgQLaAqJ+2Bo2UlRIrgR9yZQgEqkfVt523DqHyzj9YWsGCyFQCqVPyXAemOjxh0XTSG
	 15iA/iw6SeZhloCJd6b47SANbX+JgYDSe/s+SaLSQmwqofnZc0hNglnRTl/wy2aKO61Wn
	 vGQuSGYIh04brkKPZnvwuyLryG0h3wfWdAZsONm5YaLR4eh5LC+1JxMc9NmrmHtdCr4Kr
	 b8rWmjfrXp3+yh928VeqtaPPbA7Hfp3qgwew95tPNtxSHVySe/AqyEVX/Rz1wAPHeoC8I
	 5gKncQxrWzzwfw8UveafLQxQz7oLJavbnpiSmWxes9AvKvNJXhEjE4CTd05IIOw3khA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWIQuRoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C461606A333;
	Fri, 18 Dec 2026 12:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DWIQuRoz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01961F000D9;
	Fri, 18 Dec 2026 12:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597259;
	bh=N6OaQBNsrwT6rSjf3180qgRtULAuHhfeNS3GVJFtDwA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DWIQuRozn2blycLlomMIAGYJkd53tALuY655P2TqZ5fy8e+f1sdowaQFAQvJp3TyL
	 ritQnL/TgAshugQWlvmmaJ3qmZ/n8XLaiYeMuoAUYPS9X5PqA4uBi1T2hVZo42NGFG
	 z3s7e4VXqpuIcxx0wmOpTu9r2WMn/Sq3NZia+jEZROpEL6ueDRr3AR1cbCYDCil9Ux
	 0+88lNzmSp4eck5pkbYAR70P0CJ6NrYRIp0yzZub2Jc0BClbR682Vc/P3eh5RCW67D
	 e/VsvrKD/u+W8nMzz3nTO8NN6nkrKT7IkhtTIhzkwWFIxTvHflrYpMqg1CMtV/Uvgu
	 iW8k1GbjQmgdg==
Message-ID: <sashiko-outbox-277637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/23] dt-bindings: usb: qcom,snps-dwc3: Add Camano
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>, "Bjorn Andersson" <andersson@kernel.org>, "Konrad
 Dybcio" <konradybcio@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>, "Vinod
 Koul" <vkoul@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Radu Rendec" <radu@rendec.net>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Jassi
 Brar" <jassisinghbrar@gmail.com>, "Srinivas Kandagatla" <srini@kernel.org>, "Amit
 Kucheria" <amitk@kernel.org>, "Thara Gopinath" <thara.gopinath@gmail.com>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Zhang
 Rui" <rui.zhang@intel.com>, "Lukasz Luba" <lukasz.luba@arm.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, "Robert
 Marko" <robimarko@gmail.com>, "Guru Das Srinagesh" <linux@gurudas.dev>, "Viresh
 Kumar" <viresh.kumar@linaro.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Wesley
 Cheng" <quic_wcheng@quicinc.com>, "Frank Li" <Frank.Li@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>, "Georgi
 Djakov" <djakov@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-crypto@vger.kernel.org, linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, olteanv@gmail.com
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-15-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-15-33971f121835@inferno0230.in>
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
Date: Fri, 18 Dec 2026 12:34:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: usb: over-permissive interrupt constraint for
  qcom,camano-dwc3
--

commit a484e47907849ca570843c457a5224d1a04d9c23
Author: Aditya Choudhury <mail@inferno0230.in>

dt-bindings: usb: qcom,snps-dwc3: Add Camano compatible

This commit adds the qcom,camano-dwc3 compatible string to the Qualcomm
SuperSpeed DWC3 USB controller binding, placing it in the 6-clock group
and in the shared interrupt constraint block with qcom,milos-dwc3.

> diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/=
Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> index dcc60562c5854..a12eba9008957 100644
> --- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml

[ ... ]

> @@ -550,6 +552,7 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - qcom,camano-dwc3
>                - qcom,glymur-dwc3
>                - qcom,milos-dwc3
>                - qcom,x1e80100-dwc3

[Severity: Low]
As reported by Krzysztof Kozlowski on v2 [1], is this interrupt constraint
block too permissive for qcom,camano-dwc3?

This allOf block sets interrupts to minItems 4 / maxItems 5 and allows
hs_phy_irq or ss_phy_irq as the fifth interrupt-names entry, whereas
Camano has a single SuperSpeed controller with all five interrupts and no
hs_phy_irq.  As written, dtbs_check would accept Camano device trees that
omit ss_phy_irq or specify hs_phy_irq instead.

Should qcom,camano-dwc3 have a strict 5-interrupt conditional with
minItems 5, maxItems 5, and const ss_phy_irq as the fifth interrupt name?

[1] https://lore.kernel.org/r/20261218-cobra-of-therapeutic-chivalry-51d71e=
@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-sm7550-soc=
-id-v1-v3-0-33971f121835@inferno0230.in?part=3D15
