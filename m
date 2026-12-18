Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596798;
	b=tY7wipnhlV9ZhcogqCczYUH7awG+POGbo89oiwTb9b2zMk5/XMswGAT4H4DQTUfeDHkh
	 fm80K6u9q5SQKCCpoNZdFyrGNedDcpz1tVAm3TBRZOZ76AFObnRPS3QsIQTcgJN0/ExCx
	 rqNGlrxr6yJGm2hf/rBpWLIJLiNyPqMuZr68J7DIPxu36M1I2XEpYh+8/9zg3O1KzYLCG
	 l0t69uP/iexh0yjg6TKQHq40z58DgX4G+XlFQca8HErZBggVbBZv8PFH2NBJm06+qZ5r8
	 8l9cWMP33pQvglZJzhLznxzWbg2Arkug4A4jn83on4dIXvJLiMSMcGDF8a1GRncSDuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596798;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=laotgtSHWLQ8VHAkL5Y/P/wY8q2G99vAAWP9sc8Fpdw=;
	b=ebXLJpQVC/egO08adsOaqyNR9fw5efKJ1GHqibR2b4Dh2dmP8mQrH4gNZDkG7ct4GBHj
	 tPxmtlzPsI1pUV5XpnHOTYTw3x9zsWQYP18/rFqIfaT2ftTBwjkuqVxIFcRQ+BSAjL+/U
	 cxTNC0yft6UbsW5qV6Ok+W/1K6GF48ZyLymd/d9IvynaqHWW6OCoCgJEkm22RhqYeVmIf
	 RaDZB5UDao+O8kGHNFiVW3mMYmaM0mo1yvGVopbMn/sZ+bP2XSXiMqcP3eGiQo0Kbd/wv
	 fYDkuTW8tZxGp1o5tNIYPv2Yy5LoX0UKmmUNTqwBhh2Gowx4PSsAQ/7B9OxlYs9igaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Po5LN7M8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE18860751EF;
	Fri, 18 Dec 2026 12:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE18860751EF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Po5LN7M8
ARC-Seal: i=1; a=rsa-sha256; t=1797596738; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=D5dLL0HpHprLOpFLjVy7gzl/F8OkmVe7AoQdDckpQuYz8NgnfDLikDZjrnFlbMqVsAZP0PjWtl8BkV8duGMvF+pWUZ31loUOK3PnczEjBfjQXhEUA+n+t62gDvE7X7DiE2unp0UJkVGAzt+1xAK+G4+vY8qXtvUAloOkVVVdziY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596738; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=laotgtSHWLQ8VHAkL5Y/P/wY8q2G99vAAWP9sc8Fpdw=; 
	b=D3zKg0sUqNyHUyuTsJ21sMoaSOJAQ2HtpX+lMkscKBCP403m6hjFWx3ixFbLfksH8xJCa1KUgOKE/vFQ6vddaM07VTXa0XYu6Xm5DAXiMKtpNJUGv7+nN5+5SzgcxObxc8QFnaUHswvQOQCjHK1YfuvaFoe4vqr5129nItkx6zg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=Po5LN7M8btvZmmeIr1UUG7vwccQns9EYl3/b0saH3TztQmKsF2DH03J5VbGWE1ZRSk401BdlDBo4YADDYkPWx8m7QXQvt8UXkNO2pmLnKHrkXc52K40kQQLsMnPABsWdYlwHZMQeJyr83KqZVge/fzu+AEVF6UI6gysXIv5+JTk=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=laotgtSHWLQ8VHAkL5Y/P/wY8q2G99vAAWP9sc8Fpdw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596735999521.8826579278763;
	Fri, 18 Dec 2026 17:55:35 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:10 +0000
Subject: [PATCH v3 13/23] dt-bindings: soc: qcom: qcom,pmic-glink: document
 Camano compatible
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-13-33971f121835@inferno0230.in>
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

Document the Camano compatible used to describe the pmic glink on this
SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c4e3e6..53668fe82f99 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - qcom,camano-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink

-- 
2.56.1

