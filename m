Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911976;
	b=ClkqQRNtHBulKZRgjsdbX6cpg0jrZTwuxWt0QnZHHYruWAhU5Shi5IhENUUOoHUHV95w
	 BU2xgTcfZq7qhzxPd9FHQmAOgZcJbr3qYYUapjX3FvASO3VVfyzgLacVy3GRYXXeQGslk
	 4zPt0PVv5tFngtrR8w7w8zTWbJJn3hDdiE5CLwKnk8i0l8gUibbLdfEaTKfbMUt0k8PVg
	 6MAWvZlV6cfff6xleCn/Mk6sFJO/6i9fcs4B7GDjixilmfodZF/SGRKbLQPZmtezwYRer
	 oQ52sA69eRxaG68mVlX1hHqOSuQIc5JiI8ci2TgG4LL1X30Ul3S2nkQAJi93/Z8Rbtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911976;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Zc9iMoe3sDz10hlErkHXJa/F9SkeEC+QA0eftfL4PkY=;
	b=yVxcwYgO/TaGbbWFpGrdpCNIUB0vd8A5EayA1NU+HDHcrsmfDQUqX2K7rZINOsUeeTE+
	 wEBHi32CHMK1x02zq4vvBbGQjNA66ctM5QyxBFrClkR7MjrndRyt3/PDAP7tG6HaMqyOJ
	 +bo0cP+qEyuF7d/1ev6VwhkPdAtH3tvUqkj07L7bEt9bYEHORb67o6G4HX4OibWoM4zis
	 moAneyVmo6YD1JD3ZIOGcj64ABMct1kY60HP7kQD3VubYlKKzsKsWTfQ93q3ayERgu8Wg
	 OymaBVkXUKDbpW7XCeWWqmmTiYCUZe7HkNTSzRNvhhyGwyMqvlE8ct8Nm9RpzSLxPFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dF02yy74;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAB9606A33B;
	Tue, 22 Dec 2026 03:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAB9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dF02yy74
ARC-Seal: i=1; a=rsa-sha256; t=1797911909; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ZR2V6eL9kgK3hi/SxXlAx3kX90XSkG4xEa0vI1D2muPXnY0tEM29sjXuFGTNeeEKOI+MhEHACvxRMAi/h1TyZR1JJZp4Gwe1SKF7Y43ct5YAfoJyhMGtiMI/J00ASqkDrVgIh1HDqZNg3Apw1+mXXT1ilWvoTtRG+gvA1yJjpAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911909; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Zc9iMoe3sDz10hlErkHXJa/F9SkeEC+QA0eftfL4PkY=; 
	b=AnFBJtqGe7qt+56QvY1satmalP3U6roHwhCbfulQGgImO7tmbcyZyE7+X3zZ0ufsfaQ6YFP9IMEbe+t9LQ52shgDw/iwhemWRXHAGB/ryRP7w3oqsGPYdAQdVGRYL9OXNGplcIGxz7Ao1tgZM1gwiTl/TlfhhBGjDRoIi10C2D8=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=dF02yy74NHKYho1hRmsbCpnKpxH5eH4dCGICo7EiYNCE5ycRGtXOwD8oy8F9ru/RN+kMAZQJZ9XiGdtis05p6iYQpktIkFdL9U6KPwUzGiFPXGm0KxxfsTF7pRzIxCsQ/M692qHOjik7NIW4+ArYqEU7uS6q87I7dFTbSD7/Zjc=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=Zc9iMoe3sDz10hlErkHXJa/F9SkeEC+QA0eftfL4PkY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911907520154.01796366752558;
	Tue, 22 Dec 2026 09:28:27 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:06 +0000
Subject: [PATCH v4 06/21] dt-bindings: arm-smmu: document the support on
 Camano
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-6-69333fbc3230@inferno0230.in>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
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

Add the compatible string for the APPS SMMU (MMU-500) present on the
Qualcomm Camano SoC.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..3d33a1767e3f 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -35,6 +35,7 @@ properties:
       - description: Qcom SoCs implementing "qcom,smmu-500" and "arm,mmu-500"
         items:
           - enum:
+              - qcom,camano-smmu-500
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
               - qcom,halliday-smmu-500
@@ -638,6 +639,7 @@ allOf:
         compatible:
           items:
             - enum:
+                - qcom,camano-smmu-500
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
                 - qcom,halliday-smmu-500

-- 
2.56.1

