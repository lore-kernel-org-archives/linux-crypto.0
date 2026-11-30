Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046420;
	b=0VbkZW8A+5FvaK6ESd+oPTrp/rDPwKbI4xTWd+YujiVhT6/F+cg3ECH0imDj1iT6OeYJ
	 wE+l+Tg2A4booJRuITt4NJ+VOZPkpaAEBhGmjn/tDE/UrSVfbKcsE7XnUs+oMjQ9RRVLI
	 Ze2qW7tKrSKOBqqwExLl8hOzPP5a8NaXAMnjAHz9CBsgwJVKHbG23ParYN1m16w/zrhLG
	 V8SiatSpGJl8VXZ3AYJQIVmmv6ElVCKbFqK+I/nOQPOmu+WVBn8VAYFquSkAvYfPZeVyB
	 yU9tPyHSu3+u1EaCyWrz2BvtyaDneTZGFbSok1QqJS7Ro0BLwnh8vii1fE1yDe8k6hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
	b=g1YnS3VUSa/xrLG4RNhVw5vjz8sv04A2coX5hvDnDde7PWuqT3Fq/CHWnt3OoWU5ETEc
	 /oxvCAM120TyxZgm9IYbLKq1X6P6D/VG6eGUz9qSLjQcR65vytTeMHO0QFOaNvgd+Su5N
	 +cMR9BjPIXytl5nos3/0jAfsV29zyxNti6oZYEw1qFtJHql34cAHV20EBJcBASXGGe6kQ
	 zodcECo+TtnTX4k2TGFuymwCDoErbP9M9br0y61WTcbmmPwqSv2ubkcOGsa3D5el8M2Fc
	 bpxH3IW4WiMGs4P7oUGUMsoVTWaTzXcJt6VFPeAulyXZWQNhBe2OwSzUmhLFHVrIYvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05hhJVEf;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D894A606A688
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 13:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D894A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05hhJVEf
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c516a194350so604870866b.3
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 05:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046418; x=1796651218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=05hhJVEfwBl4Qrrap2EMbqdlq8aEwepVNlq3yBoO2i9OgmclPUIiifyboiBkXj5fHT
         5JAW/ViaDa2VDZkUzvKJm2o3MgNLAYv280U5fes7aJacvn0ASX6i+IuOnnjejFIfMMv8
         3GabuSW72nW6GwxKPNOGBPcoKtoMdszFq7GcOSTOX7XPZUfZ9sZk9QFSGR0FsHmOdaeW
         9xB8YBqaHmXOdRvP4F01H7sLmxDWr1iW+lwTkMljtBewT8iVrH+tWREZ6FrxLbCR2iYW
         Xc5iiYBZdRNXKzxF+SAtWMv8Tl78+Van4zHd+sE0uO7ZuGNRaskfEjuKwIsvH+o29pcd
         vI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046418; x=1796651218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=nn5Y/0Fm1SHRux3ZOQ6W1bxI87EHngpstlmJzSBlXK6aGLtz+tEE8w9lWXJEYbeKoT
         lOL8exAiOb93qfwlznRoRvVYX8Yg85pxZ8wEZzGYP11sIFzEMYCwURTB0NvTge9yg0nm
         DceJ5Y9JEWpKe59tHY+IcyFCyCxv4NPwinYc9HbDB3wZ4hr/i/pXITiHHEzVMoi8u5/R
         tK8dSvv58fjOrumR1TYLYqSunWWziiAQsEXp/MHSML8g/Xhz5eEJJBd5Tbnv863AbPTd
         scrpdP6bj2MWeAI1ZoQnLWQdeS7BR4rumM/KxCJE4f9PZxMkD2/MTisRWrzVYukz353R
         26bw==
X-Forwarded-Encrypted: i=1; AL+hErHyuzIRui+UCsX9rj1Wzaf4LwvMkElCKKug7IYkOLLuJpfDvGG4lKqlOx4ANSS1dmJPDl1KNYzc62F/05Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iGf73ORxo3hgBCVSC2+pUe/hJ8RzUs9vJNg0SN+wspMjJBT7o
	OARdcgygQNkoEJLTDiUTixusK5dbl7ivS1ZFQ61anDoyJWu4q+PXqScK
X-Gm-Gg: AZFdTZc4/TtmGh4h+I1WstHc3eFUr90ikGzFo4pCn5RvS/Z2eFxszQPu/yuJK7XgtWn
	VrrOr74fgjUNaUQQYefbV88VgoVlndyaYF1eZSNEZC/Kr8i0Y6IR7ayTY/4Ri6zCdCOJn6E0Ebz
	pDTmrWam2R+eXQsW64NF6tqgTiuD0RGTTheccXWHbqPSc1V3hXNZcya6F495ZNG7Oiog2j8/B93
	GfiAQsd1S2WZ4pFlwpO1WhPksY5qPuSSzVEv5EgPstcLluORosvxOfcloS4BJ10Y7FKylOPjk8z
	gNknpZX47wtWmgPzPGOqZe7B2z12AnfkY25b4vg5ZK7CM2DuRbE9wwdZ/7UjuOeAiwUka2fZ9PQ
	eG3Z9IP8Kr7O7GeEYdlmWSN9Y5PyREjHnw7nFWbNOmYosPN54t4bwhR8781FFjhR94D3ZY01+t4
	vjoijQWETOX1bmwo7qTor/JcGDMlhqCHy4PM6ZA4qLIyPA2Q3+ijQlFkS3cwHu7BnZo0+QdVPuU
	utu92YkkBlId19uakFs1AM34rPcXsLqQXZph66rAAD9UAiO4GNBs6Wy4WCv76jMeGLuGIRzjQ0G
	zSnoyMWwJ8lKhuytJDB+9+93MEiBC7cdeqalXA==
X-Received: by 2002:a17:907:3f0d:b0:c52:11d5:d528 with SMTP id a640c23a62f3a-c5211d5d579mr200141966b.39.1796046418277;
        Mon, 30 Nov 2026 05:46:58 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:57 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:22 +0000
Subject: [PATCH v4 08/12] dt-bindings: firmware: qcom,scm: Document
 Halliday SCM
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
Message-Id: <20261130-halliday-dts-v4-8-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1106;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=OQO+LwEeY64jVYcmV4r5bBUUpcSQt6/n4JPVT4Z/sxw=;
 b=2dGOjP0yAnzCub1ul+PEcSVj/RAuvhsNHgVT/nZ7U3g4RAybqURd/nrxS9VgkdglP8rSiT6GB
 gmycYrHLYBMBIxoo0dLXlqAPcAvCVVHmbSKc/duSNRZ5ggmiyPJeRPs
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SCM on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..fb3da66443ed 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -25,6 +25,7 @@ properties:
           - qcom,scm-apq8084
           - qcom,scm-eliza
           - qcom,scm-glymur
+          - qcom,scm-halliday
           - qcom,scm-hawi
           - qcom,scm-ipq4019
           - qcom,scm-ipq5018
@@ -225,6 +226,7 @@ allOf:
             contains:
               enum:
                 - qcom,scm-eliza
+                - qcom,scm-halliday
                 - qcom,scm-hawi
                 - qcom,scm-kaanapali
                 - qcom,scm-maili

-- 
2.55.0

