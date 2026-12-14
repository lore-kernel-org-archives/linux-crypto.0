Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246514;
	b=kpJc7NfN5vt5iG6F6EiDVpiA6+/mIBRJzh9IcnYFKfI9e3OjJNAjToo38K+gmYaGaQ+V
	 5GKEzPhX0NqOrmVXL/ZLC+AiuG8S+G+OEH9KU4F3+ZE0eZHIhCCFF8kah2S01Zx/E/PKF
	 ovWR89h17cluMmDgQKiykQIqQsdBpnmfrzYZ84zQcYlvIxOhLyVvAUFvTNagOHhzGY3Ej
	 uuf1rQcgb9XcvU4DUfQYR4onuUlZaDwWuUnTKyawBMKVHaEjKOTzVCL/wEqnn6IPmY7uk
	 vSptymOy2ke9dggrd2xNK+9zxy+TAW4NFPnkHt21PPdQkBzVaanW+fwZex4epGGuYXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246514;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=RvephvojaT+kQpKLlmrbYb7i2aAfQ/CuP/9xFBK3Dv0=;
	b=OXS2jTKJ7biyTbw7yzUaLxOzt1pUUL2BmoSpakJbm8Vg9BcHQW9lDfTu8zXDKaGgbed/
	 vfxn7Em30Zn4+gVOQhm1zSETLdPZkSTKFHwd9zMEW1Zrqc0LUkOJUb9KWqDi4zOnC8tSF
	 ojTZUK3tiWUJIV2zt1J+HzhZEzhmAzy/leDKB87rIbpJNY9YeGzwyng9JmNXCamtbzPzN
	 8hFvFygk/r9nD0ZeWxZJE7UIIU1vwGn5xolB67vGsb4jFvnkWUcbtxZPqkP1IwHStrNl0
	 P276R/lsK8dl7sfTcWsdnwsY17JzndcCevvc+/v/RFSm6edxe5TwVndcHsJgF5AUFyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=eRiRKL+K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716F8606DF33;
	Mon, 14 Dec 2026 11:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716F8606DF33
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=eRiRKL+K
ARC-Seal: i=1; a=rsa-sha256; t=1797246417; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=d8d5gWgqhi7vyfkI5nqa6NNZd4aqymrrUenY2X27BGuIQtWR61/RushAtzVoSVivbDI58bnpwpQJkBHmJWHmHQXuUEMBY+ekfoM6Yccp47CdDwcpE5/p7J7vkuBAbFm3EbvIq5y++KgIHle1BSxcam4gc3yoas8bi397Pv4QkkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797246417; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=RvephvojaT+kQpKLlmrbYb7i2aAfQ/CuP/9xFBK3Dv0=; 
	b=PktBmV70lxMJFAy5JGxEiBTSgdsuEi9DnXA7dViXZUimYWxZrk4biQPz/TmHMzv1gFIyRDwJhk3zvFOQKFnGPhsuJSEd7HOGomx/uz/z+HShd9NyuY0mNx/xkkvuUF7X9EMVGqI0Q4QPXywg8yByaUXRhxX5FtHaJLuOUoGoTEg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=eRiRKL+KUH/rMfdeKImlntEdE/wWfm2RI283+dEboQy4Nd2EW2hhZ69+6jLvxfUmOqXK+L5vHMkpmOcBIN8h1dy1+Z/UhK0lmVwXBv6okML9qXu5OiwAdAlceHhX4Bq61Ne/dVzR0A8MZuKdjGsprDckr9xyKG/YgcG230oDxxc=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=RvephvojaT+kQpKLlmrbYb7i2aAfQ/CuP/9xFBK3Dv0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797246415380752.8549980170475;
	Mon, 14 Dec 2026 16:36:55 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 11:06:33 +0000
Subject: [PATCH v2 15/22] dt-bindings: crypto: qcom,inline-crypto-engine:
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
Message-Id: <20261214-sm7550-soc-id-v1-v2-15-05cf157bf454@inferno0230.in>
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

Document the Inline Crypto Engine (ICE) on the Camano SoC.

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

