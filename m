Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380303;
	b=w5u/NBEp2+ZV/GGmmWNkzAINMQUSPl6WEB2IA08s/o9WAZvMuJgzWaTZpH2pKfeoeY7Q
	 ZcFpwrxFgD2PjUzwAdFRdOkj7e/IXkdy8/4OTasAhEjx8q2xMN8SN953lsQowfQQR62Au
	 5hL9hwbHnSi94efMBAxfDl7G7kuZ+KHQdOLKro7qr8XD09WlPzbVut7V7RsICp5NqGUnc
	 cftP6EAd/GqZpzD4s9pBew8OFKir9y6LSPmAl3pIHwQw3LdK+4w3pSG5MV3vwou5Z3Pxt
	 QLMj+z6gU456B0TPoP8L271LhmO1WoPxufhqtruiUm0tOkcVVZG9vU3Ok2tDLcGNx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=SuqnoHLC60tE7ycqX4KxwOkXviQCHrcpCz7RIc2p7A8=;
	b=Fnv3+xjPFLBmOPq3jkaXUUNufeVnLtX9YSvPRJWPwL8BBpv+ZIwERuaju2upJQ5ZgwG4
	 os1pnLoI7ld1VXz9XNOirsxfVYqD/PCmqqZ7N/DantMDvNE3ZaEaf0snlxNTQO9w4QmB5
	 W9zkoTfO09uGh5LT5WFzs0ZMED8xxTkNVGMFOsaVeiIxrrC2YoMzfWXN7Vc3UR/wnn0kn
	 uH1L2EvRBJAk795CVkaK6TPFEy6FnZH0JxTyuuCj39XqE2Kh1xjgQtfYqXDCHtsnvlXcE
	 qb12aHAHOR6nQd7m4NPvyrSwkpX7hqZfzc6kCtdIz9E5ASEr2GJV+Elcrhg99OUpmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beagleboard.org;
	spf=fail smtp.mailfrom=beagleboard.org;
	dkim=pass header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=Lq12HoZs;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E8B606A338
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 10:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E8B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=beagleboard.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=beagleboard.org header.i=@beagleboard.org header.a=rsa-sha256 header.s=google header.b=Lq12HoZs
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so1074214eec.1
        for <linux-crypto@vger.kernel.org>; Fri, 04 Dec 2026 02:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=beagleboard.org; s=google; t=1796380302; x=1796985102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuqnoHLC60tE7ycqX4KxwOkXviQCHrcpCz7RIc2p7A8=;
        b=Lq12HoZsQUgVikpV9RyUhU3egXpUHYpNRLNPObkCMaNzLiK4Zbu9QhEYcQt1egXOJC
         cgBnvoCSDz26yrs+3LMvfKaGV8FGJpNLfKsqzkplF7RD9lNaqHTc7HalCvNiTp8CJJaq
         huPPETzABfjlVrYBxa1s8a0WGgTjY2WOj1QBriUMzy8iGZJf2dwVzMZ5rFBnhOklJ306
         OXY6FKjIq4WC6PwVlC3+jOe0WwtFZHvkPRSCS3xv211McERn1sEm1FoQgrh1Op5Sk9Od
         63jAGRVbSObpMzd0njulzzzpj8UIyXdLoSRKmePZFAwWaogRqCX9p/fMEf7dtiHR5zEq
         yZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380302; x=1796985102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SuqnoHLC60tE7ycqX4KxwOkXviQCHrcpCz7RIc2p7A8=;
        b=F76K23Rj5TpX3dT/DqD78GR1n/JKxhUGLn2NfyhtpVm5CHAi6st6VHQPhaJxnaRkyS
         9Xu5U9BN10/Nd1spZXCkpRswpE0Sb6/IlHh39/fp2XeMETkrzAFW5sIcdW3DX2KONSHG
         rsTYbvpG5SzEbwGlyxYBevfugNuMRrVhz6jCQe0tQjzlDcgq/17DyRqtTmvZ6GGRHZQK
         8duvF6k7G/qOoL6rUwLRlCSVKRgcPqwSRtHSQzmTvDFc2cuzdRMfY+8793Cm/8JpvVCR
         L+sAwfapagvZgP7+4JRLOFtl0SoIrVavM+PX0Ya/H/yCyDkMVD+GBOmDSMmEhi8AtnDl
         EubQ==
X-Forwarded-Encrypted: i=1; AL+hErEEyzAIw7SeD0lSzP5pFyEaMakI9ZtYH6gOYloPLOwh2d/hK7B/UnSK7Tda4l9Y15K0+GNgBZ5G0jIS8cE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fGiWNIlh/7dBjxFmCwzpQdc6OFT8k2B45UPDmpBMq10kHY1n8
	nF27Mwo+W4k0D6yvHdyCvpzV5V5J3gznLSFcep5UMpgcakEciTGgIGt1dfIFJ19krg==
X-Gm-Gg: AZFdTZfWrXV4w/1vhn2GxOVYZEwtpCdm2y0xa4QSv99TWX8YcxR+XURTN9hd25qfx9N
	KIQcD50AidlPimpVfIdU7EzLU3gNwF6MZhO1L/QqfoKWNB9yQNDW+PzY/wsPJLhNsSLjMhcQAby
	aP/nGABaTs1qABGAvtDcZ7zOUZC81GGL27MeCYTh0Y0r0Cn1ucbkoMQ+c2sIkERWSt3WuOSjZCd
	Y5pCphuUl2KMt9Idj3b0VDKBTK82ICVfJWjIDQYE/miA3dztvD1zNcypDWlLsg2i3w12kHKbh2T
	GZod6KAXU1Lf1O1b5amXoBaoAHPXXdj+BUtSNA2q6dZzy27JbDO3XUmIL+HJ1wdBV6AI9xe/8LZ
	WcvMnydNwJrMlRf54xVZk7ZI22zB/pFwrd9d2OimGSK61iKAh4Ni53zDZlcvf0YH01NCYc8U9mM
	CFhy0cWkT9Xe1a5bIks+3lIf8shnNULBxIKRkr6MXwv9dKXktw4N21ZF/D3MtsaRwAOFf7PPLDZ
	T1bVXfc1WEIPYmS22TRqzUIsLpjdzp1zUYh5vA/055ns5cqxk8S+0Z9BE/Zrm7/06yb8JQG2/rf
	lIrUO8SJ54l5pcnilTJkc76nWSRmjqTG4dHj++iD2Q==
X-Received: by 2002:a05:693c:8116:b0:386:319b:fb0f with SMTP id 5a478bee46e88-3875220ddf9mr1951320eec.38.1796380301673;
        Fri, 04 Dec 2026 02:31:41 -0800 (PST)
Received: from [192.168.29.54] ([2405:201:4019:32fc:3c55:6b24:5147:322b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm9383608eec.10.2026.12.04.02.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:31:41 -0800 (PST)
From: Ayush Singh <ayush@beagleboard.org>
Date: Fri, 04 Dec 2026 16:00:48 +0530
Subject: [PATCH v6 3/9] greybus: svc: add gb_svc_flush()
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
Message-Id: <20261204-gb-uart-transport-v6-3-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
In-Reply-To: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
To: Jason Kridner <jkridner@beagleboard.org>, robertcnelson@gmail.com, 
 Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>, 
 Ayush Singh <ayush@beagleboard.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Markus Probst <markus.probst@posteo.de>
Cc: greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-crypto@vger.kernel.org, 
 devicetree@vger.kernel.org, Ayush Singh <ayush@beagleboard.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1952; i=ayush@beagleboard.org;
 h=from:subject:message-id; bh=21SALhStB9hN3SxI6nEzKxLELTVKBBrP66H0iLB6otk=;
 b=owEBbQKS/ZANAwAKAQXO9ceJ5Vp0AcsmYgBrEpZh5mnoFQCs5GpKD8biIChLGMM+OOP873qwe
 VRvDuD+6qWJAjMEAAEKAB0WIQTfzBMe8k8tZW+lBNYFzvXHieVadAUCaxKWYQAKCRAFzvXHieVa
 dGoOEADA/kKoWAGqTcRZE/MEYDJTfzM/cQqmwduuDX3+70RPT5BJ6/HeF57PhX0H7dfWMUtKk6b
 dJaaV/SXoGvRsnccYdxTKkZHteq3mfeKvuPuR18fImzOyzpb4zTS9sdb5cb4FXCpdL1WNjO9a9w
 HsSJZlDXzNWhTEQki3TTxnm/jwFIzofCdBezygr60UkNA1gx3q/Ip3u9j76gIceZ6gUgNqfYXBx
 J5jOrOYzLlda9k+u/0HrleEAUvxyI8xn+d/AuxgPob0l4wsPMwpSzQsDXjJy6yhxxR2VtXlihmD
 CGgFQB/2op9PJv3JmMcyCfLWobdvmPScbOpARcuZelGBC9qa/V7kOPwQlZHumSL/Zfpmk9vksgi
 FOrw3soBHAk2Z96mHze7LGeqff9jG7amM/uwb94mmL9aOgfAbMZDN20HVEUGhsOnQLWATLxtiwa
 1X8565z8E904AY3N9VmIJOuC10weaakwQz0eFyFphc60ULqYFAVH90FrWUSZpiJ3YDeKu8jC7V3
 2k4rZNEMLKVNSyzY/2/AKnSmexnMKsiOoz/kTJFlchbxgGX4ZvvNmvTcR4P1GJlnuBiJBLiMwNa
 FOuTj/Vfto7MaxIsJ5jMmCgYCp1XwVML8DP9lM8dIpSN9DcF8UyIXzAQoIL+++Iy14huXCA7OuA
 8Mw/ucyvFiNtKbg==
X-Developer-Key: i=ayush@beagleboard.org; a=openpgp;
 fpr=DFCC131EF24F2D656FA504D605CEF5C789E55A74

A host driver that is its own SVC, such as a software SVC, injects
requests like MODULE_REMOVED through greybus_data_rcvd(). The core acts
on them asynchronously: the request handler runs on the connection
workqueue and queues the actual work on svc->wq. The response is sent
before that work runs, so it cannot tell the driver that the module is
gone.

Add gb_svc_flush() to wait until every request received so far has been
fully processed. It flushes the connection workqueue, then svc->wq.

Signed-off-by: Ayush Singh <ayush@beagleboard.org>
---
 drivers/greybus/svc.c       | 14 ++++++++++++++
 include/linux/greybus/svc.h |  1 +
 2 files changed, 15 insertions(+)

diff --git a/drivers/greybus/svc.c b/drivers/greybus/svc.c
index 490577731a19..788d95b4b87b 100644
--- a/drivers/greybus/svc.c
+++ b/drivers/greybus/svc.c
@@ -1381,6 +1381,20 @@ static void gb_svc_remove_modules(struct gb_svc *svc)
 	}
 }
 
+/**
+ * gb_svc_flush - wait for received SVC requests to be processed
+ * @svc: the SVC
+ *
+ * Requests pass through the connection workqueue on their way to svc->wq, so
+ * both have to be flushed, in this order.
+ */
+void gb_svc_flush(struct gb_svc *svc)
+{
+	flush_workqueue(svc->connection->wq);
+	flush_workqueue(svc->wq);
+}
+EXPORT_SYMBOL_GPL(gb_svc_flush);
+
 void gb_svc_del(struct gb_svc *svc)
 {
 	gb_connection_disable_rx(svc->connection);
diff --git a/include/linux/greybus/svc.h b/include/linux/greybus/svc.h
index da547fb9071b..ced5fc3a9c6b 100644
--- a/include/linux/greybus/svc.h
+++ b/include/linux/greybus/svc.h
@@ -63,6 +63,7 @@ struct gb_svc *gb_svc_create(struct gb_host_device *hd);
 int gb_svc_add(struct gb_svc *svc);
 void gb_svc_del(struct gb_svc *svc);
 void gb_svc_put(struct gb_svc *svc);
+void gb_svc_flush(struct gb_svc *svc);
 
 int gb_svc_pwrmon_intf_sample_get(struct gb_svc *svc, u8 intf_id,
 				  u8 measurement_type, u32 *value);

-- 
2.56.1

