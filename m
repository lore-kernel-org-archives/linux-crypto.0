Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793089;
	b=oxQsB1HbbIOtsGV9+0iye1L+KCpBPCAlSgMBBgvK4BwRb3XRNBaGPj6Cw32v03YGAHR6
	 Btxjqh6OR+X1iEEC9RMVOPV7DZjeHU6LqsZ5xzKMmUXP4D5zUWyDGgZWZKFpDv9f+wYqt
	 xJYAx7ze0kEik7wsMFnbJSeKZ22HR88YWAl2cAD5gOh3nQeeos+kMIhv9opI78sZxwCjT
	 Q0UzZivQiG3IS+ZYkGAA9kx+1XrcNhWUbsgOCfVr4Nkis0w0kf4Lhr6n0VuvU72KrxtKy
	 en393p0AOpfY34p+YxJhZfrXwcZLw2NEpvRh1GsZSnPeJ6p1KJ6/NXo42TRtYFgf8Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793089;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TXPJUe6w6QVQKBN1qctWQwfl2wTNHAS/QX8Jw/7JFsU=;
	b=dBBKdvYMTYThbA3oQpAf9c74BjBy/5cBvVK+RtaTwpglbWobbPp0YBwhk1HDkJyNZpvQ
	 691Wag2BEZJA41sziRuhIKsCqLfM24Scfi/V0xHtbZ36RdFYXgY9PyAN3wAH3BlcTN4N4
	 17jNiRoOWVBd/NgDm8Nk/EiT0ujlPE6QH23XaxSMynkh/8oXr4AUHbxYndB3BuIGqEhXi
	 4BpMQkSbkbdzG5UXuQbrFT9tP94gaKDNMjYlPWHSfA+cRO5bSYEEZrXSolPgD+2hj4Efw
	 6tQehYkrFXDVTqEpph63PH57ttut/GKbdf3V1tueLku7ESIcOApkTJnk0Urab1rkNQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lr/8Iijy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B029606A337;
	Sun, 20 Dec 2026 18:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lr/8Iijy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76ACF1F000DA;
	Sun, 20 Dec 2026 18:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793089;
	bh=TXPJUe6w6QVQKBN1qctWQwfl2wTNHAS/QX8Jw/7JFsU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lr/8IijyhqIzN/OWkbAJe5ifEfPxPglOH4TLBDb/c7/G7LnpIRudU3Z8R9SefWdnR
	 z8EvqE6yM5RAJJlij/Ne1wreiOY8L9t7ZyJ8lyRGRPEwZcCw3KlA8JktXDT4E2OkrY
	 VGG3daqFTyjYhyZltyzcRnDukiKPwU2sRR/Mj8lNHNDQOZhvTy+FPSypmhUwhGXq9M
	 zCw+ETPkLQES6e0SW2it2IDdFFbCTxfPRCU1XBMDyXUoO5hmtaDfndubVn6DRY6NbD
	 kWJ6No0PIcB4u+vJIIecsPGhSPkeIlp5yw+fbVVB/w2Wn18Bz6sC0IXGenC1uTDQTU
	 btwVlNBe/0LcQ==
Date: Sun, 20 Dec 2026 19:58:07 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Robert Marko <robimarko@gmail.com>, Frank Li <Frank.Li@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Zhang Rui <rui.zhang@intel.com>, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-pm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, linux-arm-msm@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, linux-crypto@vger.kernel.org, 
	Jassi Brar <jassisinghbrar@gmail.com>, Robin Murphy <robin.murphy@arm.com>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Bartosz Golaszewski <brgl@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Konrad Dybcio <konradybcio@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Thomas Gleixner <tglx@kernel.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, dmaengine@vger.kernel.org, Lukasz Luba <lukasz.luba@arm.com>, 
	linux-usb@vger.kernel.org, Radu Rendec <radu@rendec.net>, Amit Kucheria <amitk@kernel.org>, 
	Rob Herring <robh@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, linux-mmc@vger.kernel.org, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Subject: Re: [PATCH v3 04/23] dt-bindings: phy: qcom,snps-eusb2-phy: Document
 the Camano eUSB2 PHY
Message-ID: <20261220-attractive-versed-muskrat-bcd9b0@quoll>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-4-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-4-33971f121835@inferno0230.in>


On Fri, 18 Dec 2026 12:25:01 +0000, Aditya Choudhury wrote:
> Document the Synopsys eUSB2 PHY on the Camano SoC. It is fully
> compatible with the one on SM8550: it takes the same clock, supplies and
> reset, so use the SM8550 compatible as fallback, as Milos and Eliza do.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




