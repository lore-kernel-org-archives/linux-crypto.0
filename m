Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246506;
	b=gMCoparujIfxf513gZ40wQX4wKDBbY5appFbbuN52tRf1If6SDhJR94bzuQSbajeAlPg
	 Z2bY3JQieiBUYRqOBqJxzhiHcOK1D1UsDc++QOcY8bxX53LMRYSwvIyDSOlHvQTmQdGyD
	 wDhjsPyuU/V92DpwBTYbT6P9qHvEK6U32mwK+U6MH9Xej0QEak5LDcq6AeApFOBAiqsGG
	 f64xyQlTFGVRGtQrJPQ6DSUouOKfw8ZLAfpM+iZzz6Co81wQL0loVbFYvRbWxUdNh5OkP
	 PFvLqwH3Tgo6qCl07/PdqkZxDEVO2KpkpyKPCniHUJb2CnVqa3dNmWRpCmNmF3VZIhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246506;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=cgzmx1Z1C6Cto29GxvmRwTt9cUZAglzwSVUK+m6QclI=;
	b=Mws6umZw/30lP/cCC4A0FuMLXz/CyoBDlZasvPgZ5FiDvp6jQP/NetEu+aucwB9I9bF4
	 yllyniC/N8i5QgpxsfOyqIgCrVbECZyauTPG3tnuDJA4TwpkM7xj9aQquIgqgNIJYKqm4
	 5OQVofMGAWNNVszhgP0muaBWF5ujWIrzSvKRUoimcy5O+eQ7oviiInBd1a5yc112AKLbh
	 dnEqBv7o4uLH2jGVQPuP/lvcUnVSFbuzA7IZsvcaL3vO44T++rR/VS1yq0S8diVxkHiAL
	 j7qdbeGs9DbnSTB1eaQRgmAynjItU8cbr8WbrCTfI+uhMTzCb9DrKzf9z+gwRb3ZKwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=JeYp9QNM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BA3606A696;
	Mon, 14 Dec 2026 11:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BA3606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=JeYp9QNM
ARC-Seal: i=1; a=rsa-sha256; t=1797246407; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=En009n1GE0azB2R7gFd+zdhb8aokgaBKqhCapD52SQ0EljyESr+jNdtvAlKqNY9P3BU7WZABmi9dDVrxoXLAaxyF0nBayUtumhdWmOC6M8Jg1XzQ6melptyWhz5q9u1VEJCjuZ8ACVUllp/d6mnFnQV8b35xUWUcNr9/WJt6u54=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246407; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=cgzmx1Z1C6Cto29GxvmRwTt9cUZAglzwSVUK+m6QclI=; 
	b=TEDEdiIjJBnn395NFgTwqkvYyWo979kBGl0k1IBIMaPU0cvF7ff6Q8eJCjlP2KgogUfRzgmT9fqHebKzPBu14Yf3xgK3IcnuOxRE0/qyq3QMr8F5OFDA/8YiYk1NR9DK/xi6YzGkQzLO2cxow5O26Su6La3DI7LL6qIQT8NfbnA=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=JeYp9QNMqne5isyw+jDWgCaTHRXzHU1C/+BMoDB5DcgOVp1ugrWWFd4K7OklhgcQs7GFCw5kp89mJ/DscKNv059MADZ218AOot3nXsgkSqiYWx13VxF0EWxltJjLpqz4u46/mJA/JfW3ooemjrA9YkKwjvjjXYKYBoQdFkZV9uo=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=cgzmx1Z1C6Cto29GxvmRwTt9cUZAglzwSVUK+m6QclI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246405204231.42973331156702;
	Mon, 14 Dec 2026 16:36:45 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:27 +0000
Subject: [PATCH v2 09/22] dt-bindings: crypto: qcom,prng: document Camano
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-9-05cf157bf454@inferno0230.in>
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

Document Camano SoC compatible for the True Random Number Generator.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/crypto/qcom,prng.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,prng.yaml b/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
index de323969fe64..40172000ee0e 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
@@ -17,6 +17,7 @@ properties:
           - qcom,prng-ee  # 8996 and later using EE
       - items:
           - enum:
+              - qcom,camano-trng
               - qcom,glymur-trng
               - qcom,hawi-trng
               - qcom,ipq5332-trng

-- 
2.56.1

