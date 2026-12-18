Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596802;
	b=nvKgGH6VV54xLNqJy8MycvZTJ/QwPKL8NXbDrYTHULd++06GMBWLRt7Br42XU+xlQmQN
	 hoLGkCfYd87gYTX9Jwepnc4EaoqN7FHCiWYNMrmV/kcTTui/o5GTlBa0EDNM19Gupj8LF
	 Sdqlk2qMXpFmTy3tyVXqt8nwhEryYd+BtZikVmK4DXNoDh3Ommrv+cPq9XtBhfcnT1Gh5
	 C615YdHsr5p6P1zpxW2grFVsLkZ0UebjTA8Hs0klyqIqKovaaywuxjamF3XyylW3/G5Yi
	 KJrDtk4VDl0JIhhKzjeLNesn4y3N5OXp75qzLQwEz4uXIjADk6e2XEA/8JiVRCzcNDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596802;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=zQz0sYv4oIUSbgrLdNfqQdjyUi3KcXkJlvGBanuuRnE=;
	b=nZIDZvOfeTNrIlqF3HoopYaXlEE3QyDlKmCyNGsa+REnhqb4PIcrGc2nrzGwMC2qkLoC
	 QNiCaXDyJFTVBSK7og2RQgMEWmC5Ulh6lwLWiTxZZiSb4b7W3911yzSTy6rqLJx/XtD7G
	 wLRS8Vyj4ytPnNkNjEutT4hvYQmWNEnB4fPW6vPCI4YXBLAJ8wruyrIgAN0lCG1Sa7zmw
	 2wSsELWlHMSoXcMLTnsSSvsD5tJaxbSsqozLdFvptfOfM87oIRAJI4uEhc/CapJz2+rHu
	 kLgNtePZbAe9Ptkvb8t0gS3y0EBO3jUXdv4YIzHaDXw3iUjxAZajtuxcKOHZpY5HFcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=QA3tr3dU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9610F606A6A3;
	Fri, 18 Dec 2026 12:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9610F606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=QA3tr3dU
ARC-Seal: i=1; a=rsa-sha256; t=1797596742; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=FM+lM6gzTmzd/ai5rraFKQcHJmrL5pOZiKJ8HCETGsUIQFwne65vFxNakmZza5LMCgkRd7D+MIY15y+72MB2qN3qenq3RVFP0B15yK2uVKHYVz/kNRcZjrVWsC6SVX9md7+O7FFrz+DkopjfLB6FAm2GXI13Mw19jOXOBZYNf+U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596742; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=zQz0sYv4oIUSbgrLdNfqQdjyUi3KcXkJlvGBanuuRnE=; 
	b=Vi7MlgMVWERwpK02SnAlqBID/ujgLP4+IcWYxf5OlHQLlry8qpb3XlA6VRP2PxyRC1Oi9SbbqWknRYmxgSTMaYrbW8yibJG1x4mk0zq1eHKDQLYphMRRmKsIncq4vHmXA5fm0jHdusZJR1Z6Z/+jS2pNjGueus4w5U+adPMoDv0=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=QA3tr3dUuSXVN0YRGUK5ewjWu5ONBcscJFpq+9r+frs0UJ3I1z3VtgcvKt8VLTVDu9AHkQ94miZHUK+P6xdofFskB3x9hf4U5pDx1lLTUD53UokuUZKtUj6ebXSmVFRXRdFwnbI5U2Kz96/cjYKoenxhq6alTnZiHhlHU5uEvhI=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=zQz0sYv4oIUSbgrLdNfqQdjyUi3KcXkJlvGBanuuRnE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596741075508.5585059343499;
	Fri, 18 Dec 2026 17:55:41 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:13 +0000
Subject: [PATCH v3 16/23] dt-bindings: crypto: qcom,inline-crypto-engine:
 document the Camano ICE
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-16-33971f121835@inferno0230.in>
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

Document the Inline Crypto Engine (ICE) on the Camano SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af6..dbcdd68aea12 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     items:
       - enum:
+          - qcom,camano-inline-crypto-engine
           - qcom,eliza-inline-crypto-engine
           - qcom,glymur-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine

-- 
2.56.1

