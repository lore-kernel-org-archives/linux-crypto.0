Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246511;
	b=xgxzQbApqxu7Q7HF+5yNE3IBakjeEvjs0+0UqwBuq3l/OrlSNXgc9J0n/yXYNDEPLU+6
	 DZRC2hew+djifBr1waFQq7+RIhIK0tRAG/dsgMXo41dycLFbHp+QLPOy7Z9N9ne+DD/8F
	 +6BS2nJTJyhh9SHfZFAhCqV0qSCCkBNEIwcTBXpjJDgQex1mlx6vOjvjd+mvF/tV57qEz
	 oJBFDuvhTMz0QOmwC19iXpTySq3NbCRgiri1RH2t3Ej17mkGvSp0aLpk00znCflCmU+7v
	 wHdwEQbEreiV/K4sDwmheEBRzIYakM3ip0MwPunn6fkuzS2tbi586VB1x2FwP4B5w6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246511;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=WKXl2YYzwvvuZL7fedhMjU4o/VGqMtyYSZkCOnPX/ME=;
	b=0ZLx9Uo0d8fn27lagmVWcBf0NtwB7yCdg8ZIiUOeaKwEU4/MQyUahPfPnl0xu3NPvY60
	 9OZ+HyYb55SiLcGQS0H/qQxXr6LwLa5Fsl4k+zU8LvNPVEwtw924jAxoa5VO+bJSx3oml
	 5LNLBS19L1c0IKDvkoHgzqMk+fuz1EWSXPP2W6TGfsJnO8yjroVkv0Vi2X0j38rlLph+d
	 WpZ8Ei+/XQGrwTc3rROD2HlDJhF/kkXGs1aZFk/PQ5T5qRAHQz5zwFMPlCL+0Gn2gRWQ1
	 ZBnBonbMmGjr5tpaab+hOlDM/6qXja04osvRlT1pA9ffC0yl49VawU022NkO5sX0LHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=bDDk7fsI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872D060A6F52;
	Mon, 14 Dec 2026 11:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 872D060A6F52
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=bDDk7fsI
ARC-Seal: i=1; a=rsa-sha256; t=1797246419; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=RpZQQ/YjHj2af/1Og8tIuyvgwc/rVhj7Wivlu3VnyJbhWrKdfnBBnl2pbDMI32k2a+MTVgYz76b7YseM34GIzFx/OJaq36iqUJBeSh4Ryq5ilwDGv9M4wwsjS42Y1/057FqD5N0wkK0+gYqOVjNOjt037FCz0h/MVXqJRnbuAiw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246419; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WKXl2YYzwvvuZL7fedhMjU4o/VGqMtyYSZkCOnPX/ME=; 
	b=ZyF5f+ifFkEwLy0ooaXsDQLlq4M/5oKmQn14qKprIRx2+5HAMOjRDV9B0GLLZAT+tV/gLCnN2MPupFvsu+8vP5yBLh9wQZ10fbhYschKGOelXeV71kzzppLArUZ/e947usYm1GjI2246V6pDdGb+VYAunJdDSXmjWcB/7xSka48=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=bDDk7fsIPp0pwWsPc8sNFWSa83/zLB7iqYZzgfLcLe0lS7JFFKMbYXUtaHhXTGEaSsJCXpaIU40DFfbePhW771tyIo4nQzn+8SKTV4KqJt1MixDjv21jlFfu1TIiXNl2aUNGPeqRRv+Jo7KM1UnkO77yrOqAPN7vgDwzY7w/ziM=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=WKXl2YYzwvvuZL7fedhMjU4o/VGqMtyYSZkCOnPX/ME=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246418865161.8173310654911;
	Mon, 14 Dec 2026 16:36:58 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:35 +0000
Subject: [PATCH v2 17/22] dt-bindings: crypto: qcom-qce: Document the
 Camano crypto engine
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-17-05cf157bf454@inferno0230.in>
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

Document the crypto engine on the Camano platform.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/crypto/qcom-qce.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
index 5a653757ee75..0fc467bd3e39 100644
--- a/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom-qce.yaml
@@ -45,6 +45,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,camano-qce
               - qcom,eliza-qce
               - qcom,glymur-qce
               - qcom,kaanapali-qce

-- 
2.56.1

