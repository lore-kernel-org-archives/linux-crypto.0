Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246507;
	b=IC+AQPfgtUnd/vkJp6RgG3ovWB6AQNL0Paqzl7ZDkGFz1EYihFiq0pNKOfwj2FbBiJCY
	 u5uTF3Szc+4PuG2xxMJhVVSyG8eoe2dWNe+47XhLnoAUQcCCgLeUeamHaCvR+8vYgvqg4
	 CoGQzcgkG7iD0fIAknUmOxJw//JXJbK5FJXIneL2jJ1QAtV370CQh/t0Ph6mo1QTsd1yZ
	 PjlZ+d7pNJdBUrpbTYeOr+WfD8QUq43ssSnCXHFTolw1NjortfJmiAM1qBVRCquOufRNq
	 iUTfA3NElOfF1NhI9apvCYqTtoN3c6/RtlqhlkW5AxFwEsUn60a7Oz/0ownSLY18Uvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246507;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=h0RvBiJyQxumYbcwjE+nKbrgOAUEG4gCIteExi17Jmk=;
	b=m+k5MptdWgG6CmQuBpXPDBp92T+kQsjWX+GTLPtNFdW5yBWJ4Syjaz+L6IfT2mce2ob1
	 3FV+TcATkCxbi2Fp9c6KAe/pRxts3+1s4B9MBMuwXM03ISw6EneBbYPEz13sKI8EfAEu5
	 WLX4DFN5jOIriXyHJrCHNaz+b149FDuDBTw9HOx4zVyfTXH//UFLeMeCgK+dQqhFAGbt4
	 oIDaLd6GtaOrH8oquNSp1hfmxq3ORDxPAbSYRS6IXZWWDTBTItrqgj93NCZ+tHKYCo2uf
	 ufmTHB3tt1Ni8dookExQXNI1K9Bet8P5+cECppGSvckL2/bItS/FSyiHcVQbz5dO8+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="BAk6W/tX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C65606A68E;
	Mon, 14 Dec 2026 11:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C65606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=BAk6W/tX
ARC-Seal: i=1; a=rsa-sha256; t=1797246419; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=HMaHw1pv6ckCxteZlLqRsX9rP4NmRCpj8h/4w4FIcWGQlT6sOFgLVyEJ1aiy+RFMUchzVwIiXY7ECBZ/AdGLw5coca3sPSpkob1Y1EdIPQ0xTiy0xWlK70P3FV+ORzZJMoYEjw9Jra43LoMT+c6gE03qRz/XechH/sdT2ggJouc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246419; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=h0RvBiJyQxumYbcwjE+nKbrgOAUEG4gCIteExi17Jmk=; 
	b=I6ZU1G55p/Y9s7ijUQabkKjIw3kLVhWIfv6ll4DVdf85aHvBSTPn00DM4C2zzkKC+c7KdAzT/wP4HJTcCfEpzqKQryMyuqMkzyA+IE+dhdjdp+8e4so6LS1ODw5QlNN4mtvHOjwhxztYWqcX7RfcPHRIJdkYa3ek3kZ2gZN+LXQ=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=BAk6W/tXhrYE36umZ10aGWia+5diRXBmQodpNQUTUb9thtwYE0GyWNe9KafwRopYTzOYpSoZXAt3U970IFbD7SmwouMdsBTy5pPQyIm5ZGRPQqR86gdReGueJTd9XsnI7djNbXTe/GCDaTmKljeDZlqTuzF4uhfXSt8/0ZOnBOU=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=h0RvBiJyQxumYbcwjE+nKbrgOAUEG4gCIteExi17Jmk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246417037852.0645924783227;
	Mon, 14 Dec 2026 16:36:57 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:34 +0000
Subject: [PATCH v2 16/22] dt-bindings: dma: qcom,gpi: document the Camano
 GPI DMA Engine
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-sm7550-soc-id-v1-v2-16-05cf157bf454@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org, 
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org, 
 linux-mmc@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the GPI DMA Engine on the Camano SoC.

It is fully compatible with the GPI DMA engine found on SM6350,
thus using qcom,sm6350-gpi-dma as fallback compatible.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
index dc7bdf7c4201..600142184e78 100644
--- a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
@@ -24,6 +24,7 @@ properties:
           - qcom,sm6350-gpi-dma
       - items:
           - enum:
+              - qcom,camano-gpi-dma
               - qcom,eliza-gpi-dma
               - qcom,glymur-gpi-dma
               - qcom,hawi-gpi-dma

-- 
2.56.1

