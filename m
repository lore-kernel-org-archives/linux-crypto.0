Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797596812;
	b=PV04G4bjrBEeLczntfLy3MTft9wZ0WbhJI9jStzieV8mz3x/my46JsTVYEMQvnkpeQu3
	 ag1kZDKzsK46wBoYfBTxUU0u4pnVOh32sEQqdFPB8AInXaU4p9yf+F14CY3W010gszfmj
	 EyY+Aizir/l/QNuhOy3GwrcxwJrMu54J+rNUxgtiVdi+SP3lGcPyFDmkihimwtsU9et3n
	 gx6cbPmBqlHep0G3TTuDmL+VwwinIsil8qHQpHUuLNbHXr/Bz0AOmMft/PnsBcLJ93Y+N
	 Vg7U3ny+k9DBk1rsDgp42kKySBK9SGkzbaRHSSE/iIZpeMiDfl+oKJ3XFOCFv/eQM9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596812;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=A9ThKA3kA9Ygn/Plz9Qhm0CIl6Mwvgv9jUIgYzV8SlI=;
	b=0RhDG9xNB4NzlxeASBioRjZNqkcQZGUNu99umUQCzLen3SWHRsxtMVIew9pLT0JF3MfP
	 sF3IjfI8anx76V5dFJo+ooFIjoEXtWODZeiLvDx1GmP3xqwWcJlsBiz8kXP22/PJQNx/o
	 S0nozVRyVBIPknGJJkClAUhhB8jiOBMLUgQm/s09bLrDOOPEmcfikbKFqsC+9RjwD0+C1
	 dDbzjJwX1XhA/aZXldtbZPbEK45+qi5mQ9hFrTMf4HjHDiP90z9RCHrHBbvgUMEsqh3up
	 V1EVNkhkjJnWJi+Y79gktLm3HJNWFaimvCFhyzwhdvyYYshypW0UydDY40GJICXUBdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=FYilSZcP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.52
Received: from sender-of-o52.zoho.in (sender-of-o52.zoho.in [103.117.158.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0A960783E6;
	Fri, 18 Dec 2026 12:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0A960783E6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=FYilSZcP
ARC-Seal: i=1; a=rsa-sha256; t=1797596746; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=CLHJ9ngsZwMC51IQo+xvJFSr9+Do7bVFNkJ1EDhr+WxYPldVLQkprws7tGwkp5S52a8NGmrzv6+uJGsLRWoYI5nIywmhXe1LMW6CXRGArWsoSR4FXRNsN5z1V9v5Ex/u0Lxh8f8zm6pn7uimrn4TDP42t8ICpRltORmye4oAeX8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797596746; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=A9ThKA3kA9Ygn/Plz9Qhm0CIl6Mwvgv9jUIgYzV8SlI=; 
	b=DGSS9vgAIc9m3CEOJ3ClOxl4ZPDGWGVytwVcuKGpk28KuTaPSWIpIXjGaW451q8c/uAfc17HWCfTtbAXygns+eAJQqJGOdiN6LnqUPDmlvjzSfUQjqZooKGuWuNU3ekr1AE/IwwyAcf7xy/mfDR85XYqAp7fQrsIwtl+8sa7H7k=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=FYilSZcP3kZ0fPVxvx8IvaepqfqpMI2+bvM4HAi8AQUo0NIdiXajEUyGtyBTMGnaAS+1A3Rwct4xdGY659CpJUQp1747gcR459/dtpO0ppWzrZM6pl7/Ox3j5XQBQqI0zJnBEGen/xAXVqiTR1c7ulEmGWR1G34e9vx69C0PMx8=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=A9ThKA3kA9Ygn/Plz9Qhm0CIl6Mwvgv9jUIgYzV8SlI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797596744471901.2562926517315;
	Fri, 18 Dec 2026 17:55:44 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Fri, 18 Dec 2026 12:25:15 +0000
Subject: [PATCH v3 18/23] dt-bindings: crypto: qcom-qce: Document the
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
Message-Id: <20261218-sm7550-soc-id-v1-v3-18-33971f121835@inferno0230.in>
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
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the crypto engine on the Camano platform.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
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

