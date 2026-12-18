Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596788;
	b=GupWPWvp0R4ir/htNSDoQoCyKlnzK1xhJjbjugcAkSeUOo5cXnnGjXJh1X8J8Ej+4wRY
	 vaTBimQ+wktSMGZlr6cYLVkUdv4sgjeKOWjS4UaJEotNOk1Pqq9HnDDMIt5etICZXFrXg
	 zpgA8JgfucyiHo7fdsZzxn4zsFEOuq+veJsS4e7xJU4dna7OLKscqZv9GZ+L824iMckND
	 50aDrfEH+I2llWzM6/O3bzKxtltowPuDdJVlb5yG4uay6GQjgfqnf2Tmb9QJlNLoq2Zz2
	 IOb+tQij0xBwJSTC0wzdU6g7BZI2VOKLcxC3rGIMulhBaY7e9JUZrtVfJEbPQqn9O5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596788;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=WN8AovBhAYAqR2GOxzyCXPKNEZDhBWgMdOXV/juRcII=;
	b=nDIY2I1+ByImjG9O3UtKa9D/G00nUS6sB9fNbc/v6qNngt2zw4ulYKSSBWdrEza+52zz
	 l4bY/lMZu/u/wECGVQZN6rMU99LEqQBu8Vt12s7/RCHXee+u/QYet7OK4+F/mMT59a9VR
	 tscBxnSRKxU1gBC9wZY1qlhb0Eok3DHsPuuRGK0z+E5i516IVpZpaQXmXmFt+2OajJYmq
	 PETFfPaNSz2bTFBgeKJap07IFd2P1mIwcV/kIT284lAIkKk+vJJM0qPgiQk2NTcuL/yD1
	 JCzOo1hQVLdXwXRFjIP03HaAfRy9RbSNIwHvQtfQz6E8/hw+2C8xV1+sOu6w4XKejyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=KBrDAcb2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5D6606B8A1;
	Fri, 18 Dec 2026 12:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5D6606B8A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=KBrDAcb2
ARC-Seal: i=1; a=rsa-sha256; t=1797596724; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=DdDgn0ihwRXLTSGFzcMqJSXS4PBMNqhiZDgfIxi1kdRzUx5iPuha46MnSSNLmqg0XKs5ccn6r8uheRAORx/Ip2FYyjsBx0ZJIoo36ohB29W7FhLPae6zFpTeMR8HgV3Cu9lCRirJYIpyf2K1oe1tSrtY2sBf31drCGadQGGiC24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596724; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WN8AovBhAYAqR2GOxzyCXPKNEZDhBWgMdOXV/juRcII=; 
	b=D5zq/IbFv8/wDEgIN7pFe0PG1gHrbF7UQddefD95yoxj2xcKOaKGVIFHYRHoMiyXMSB/bZ/yTpFeRxlAy3ECCPQzKhqlB0UK7cor69No5KnnmceY9xPvoyzR1lE7CQDYNjobDEYqu78oDMrUdNDTz1G2qMWWXJsqtwUXNz9MVEk=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=KBrDAcb2jzLRoNGwAH1cmlYZMEe7Dn4JumK6jpUBQmOBQ1PHGJ0OMsfobSP14gUG/Bj0WpD+P1IUKK9CYHO1mSD7D3YSXijYDe60XS4GObEfx6STKWJbgUBpPFrRukK58uoy5pLmMGhK59S4/xtLoH8gAx664lnqL5kPSYDHTTE=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=WN8AovBhAYAqR2GOxzyCXPKNEZDhBWgMdOXV/juRcII=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596722615601.0310251387772;
	Fri, 18 Dec 2026 17:55:22 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:02 +0000
Subject: [PATCH v3 05/23] dt-bindings: qcom,pdc: document the Camano Power
 Domain Controller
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-5-33971f121835@inferno0230.in>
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
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the Power Domain Controller on the Camano SoC.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..95a01d37962b 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -26,6 +26,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-pdc
           - qcom,eliza-pdc
           - qcom,glymur-pdc
           - qcom,hawi-pdc

-- 
2.56.1

