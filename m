Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797911986;
	b=D+GmUR9Ky47CNMb0+B8On+8lH+2wLDU0nhJxKtCZJs+hInFwA9iCjfx1haE7uSvzmCW1
	 k47lTnoGBceiNa6dfLK65lKPU1iHATfSmL0bFB5zlxrbJesr+uKbSap7k7lkj1OgNqUyj
	 etiPm6iBkKQxTT7JPAYEYJ9xenkVhw+nBHXKIEzDsCu6rD0U+hVkJcRZ5s8WsBLK9Dkve
	 R0VxlDqHnjwmLcOILQ9TzRFNvNSyXgSgo34CRmqBZnVeJ03JSjdVh6RcpLEfBWdIHAW6N
	 /Atk97JymkN7rb5WtQgPXo1ZlSJJeMsjAHjV1SKx0Lt8jHz8hgkymqskNaHKV9WBoJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911986;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=2x9G2PUn/apB9mj5u2GEsdZhUJezivTmrykcw6/suU0=;
	b=SziVOcAiMYbqZXYMedmUXcZmM06lGYOeN6fDMtnGWKzrxF4NyHVGdUUrMsvS6zK5g1BC
	 si33reG8EhLZ4Smax/IJJFCrWoRYvkQ+jYrg9Sn0nR9nVacF42HVshZQT2Q1SSw62cY7A
	 Ustcf4gT4TO+HGSUjbEIOnlSlKmspK7z9HMQNMtBwR7LewlLu9SuNOr0SVKrfBG48T4Wd
	 g623CTj+AFbTVgw/SdXTRV5rH1+G8M/lGs9lrpzw4JSelKJZfWRrpMU0nIjTVLKyBcpc7
	 72jhPbZ5TfN6C9YyzlEdYFQgGAALQlcaONfmujGJF3RJ44jfSWFcMFP3tsa4qfHTkgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=RtuMB9qU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6974606B418;
	Tue, 22 Dec 2026 03:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6974606B418
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=RtuMB9qU
ARC-Seal: i=1; a=rsa-sha256; t=1797911929; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Xsm/QxBLBO7ozDtTOlFmj2vAaSuKhNoq31QXPmt/srRLv18s75Vnot3ctXDDMbbQPsBdI+LauTo8rBOI78k3cLxHdO9BEsYefyO/KNzlJ9/jwaen6oCPnBhF56SPzeDJelHW+2dmxiAL6YiV3DxzUM7HJIZLntpAhoQoJdMjTTk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797911929; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2x9G2PUn/apB9mj5u2GEsdZhUJezivTmrykcw6/suU0=; 
	b=CDpazItrOZ9rp0cfRSIK62hnpzmDyyBoikYaZdO12q2s42IWh3Kon8PuKQPCsbxAvj5xU6ocmfxoAsActLxXa3nwr9JhAw8+G9n8NMMmR3Sv8xcpWX5PIbIDaqHFHU2Yze8apb2rLBdk6y3k//pI+8lNlf+7AckeZglwok9QEpg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=RtuMB9qUIL2WbuxlnNU+PUrHqxVVq4/bl+iQjuCuec+Pq8RQgFEQbgipey4lF0oIQ9vej9nmEBY91b5+v1Ge24HVxc7yytqQ8hvRdGY3XJLdgrStSzdSGumBQ8hDd7Tx7TLc0HnJKLys46Q1ahyDdd/jKTRNG9Sa4F3tGRn3I/I=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=2x9G2PUn/apB9mj5u2GEsdZhUJezivTmrykcw6/suU0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797911927321643.8947748361476;
	Tue, 22 Dec 2026 09:28:47 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:58:17 +0000
Subject: [PATCH v4 17/21] dt-bindings: interconnect: qcom-bwmon: Document
 Camano BWMONs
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
Message-Id: <20261222-sm7550-soc-id-v1-v4-17-69333fbc3230@inferno0230.in>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document Camano BWMONs which has a BWMONv4 for CPU-LLCC and a BWMONv5 for
DDR-LLCC paths, same as SM8550.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
index 0f7f512fd66d..ad2527356165 100644
--- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
+++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
@@ -25,6 +25,7 @@ properties:
       - const: qcom,msm8998-bwmon       # BWMON v4
       - items:
           - enum:
+              - qcom,camano-cpu-bwmon
               - qcom,eliza-cpu-bwmon
               - qcom,glymur-cpu-bwmon
               - qcom,hawi-cpu-bwmon
@@ -50,6 +51,7 @@ properties:
           - const: qcom,sdm845-bwmon    # BWMON v4, unified register space
       - items:
           - enum:
+              - qcom,camano-llcc-bwmon
               - qcom,eliza-llcc-bwmon
               - qcom,hawi-llcc-bwmon
               - qcom,milos-cpu-bwmon

-- 
2.56.1

