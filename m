Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596795;
	b=KvsnmtRzQoFRDA5DPc29DYyoVz3Rzm8pXtmAMEH1idJOU+P+fhaawvTONWkyoFRZv07Q
	 de7rpOl93NVj41jStXIjOfCJCV2NsGO34er+4yqvshs/wRQdFelT6xPhnVxIDLiYxUk9i
	 Te3cVdeqBtLXvAeggAhWMUV1jaXpKm6zywCd59fxceI5cd7GjzhRmHwdahEjPiywpEmmr
	 XVtQ5iZWlAtoRO6nr2PsVeoBtZTEZPgNdS9wVCz6bwjo5Sxl6sRvw/zwx66E02BSTgiLo
	 YJGUhlc7Y+7zHIDsGN1oeSg3Q1+iE2lQiN/UbvM6QOXGaqiOIRii6N/Y7+GWJhtcl+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596795;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=WkbFZqUp8qWA2Q9v5iSeF0MsDnq2RTqO5eF9JleiUns=;
	b=nQWyj3xZ5EyUOHCVDTI294RpuYHcbaYyBdDxeuHTpFYDCGWRmk/MEvD1HGCGhAbTUlcF
	 8Eze+M1XyIDp8ShDk30b0I4OWiBM67+BkPdPxPSYicuF1Ia1pWWzz2M/Ah9klYngTvkkT
	 zHEgUH4BJDdzR7jDe2LX+A7wzBzUkdY9+SKIq5GRYjFeloqwa+/3PxeklhhjRGtKzm3rY
	 r6qDHeOEiE7t7cZWYnondNwmLQdb7ziexUr9vY2sg+xjOdDqNkgZWTTsWa+Cj9aPWDjF1
	 PB7lPfj/ViZNGd8qqakBjI2COszIfnubEBzE2d+6T5MnSzI3nnliBS1CjwFLjvrDStg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=RqEzyVOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43F2606BF10;
	Fri, 18 Dec 2026 12:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43F2606BF10
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=RqEzyVOo
ARC-Seal: i=1; a=rsa-sha256; t=1797596728; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=bBQ7K0UNlulAjXSFs2CKmx75k4A3loekS9eJmetH8LtoBNATAUA/NjDFfy39x0iNzpb1sRvch4VRZ3L9Q8dUUMJfWdB3u1klvmzpXXav3w1qUiRb1BjavC0yscC/KOLtMyQ06obPbS5OCvAcgkDgJKVz0WlnXyz9UV5XI2GVyQ8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596728; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WkbFZqUp8qWA2Q9v5iSeF0MsDnq2RTqO5eF9JleiUns=; 
	b=C6J4nm3UyRcH+ESts2q8QEXKcqUAWSVWGgYgonknWIi885lS9Wpjm++WJU6kVf984T3SvRtQUPDn6oTIHmBPOnQmTffWk7TT//yGJEBL9JQDmSSOud5eLXKp5TjReQPJhAFGJ0lb8bi+aft0jNvLTX827N2G8cJkHoEFVwEH4Eg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=RqEzyVOonmeap04i3wGKj90sAD6QYTdURW5K6TWS9IuGMzLlEPLUwj/HbnnZET3dzxZ5nvRY/uc1qgMmbWRjFkvfB/rtFJT0k/QxepPv7RnG8ryWk4t3EWsbRXNn72qVWTOJQN0J3xoXpAfTqKrfxoehaBM5bxqfEqWGXESQLxs=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=WkbFZqUp8qWA2Q9v5iSeF0MsDnq2RTqO5eF9JleiUns=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596725950758.6606799383657;
	Fri, 18 Dec 2026 17:55:25 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:04 +0000
Subject: [PATCH v3 07/23] dt-bindings: mailbox: qcom-ipcc: document the
 Camano Inter-Processor Communication Controller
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-7-33971f121835@inferno0230.in>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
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
 linux-mmc@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Inter-Processor Communication Controller on the Camano SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml b/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
index a378fe8c7148..7040a0103f25 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml
@@ -24,6 +24,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-ipcc
           - qcom,eliza-ipcc
           - qcom,glymur-ipcc
           - qcom,hawi-ipcc

-- 
2.56.1

