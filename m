Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206268;
	b=UMZCm7uX1I9BS5h8bPVY7A+NO37GPcOASOc12Wi4ZW+l5U/EolkBsOtKtgQg9Z0EG9A6
	 gx4hDf7MkjLZ4UcVkA9IZOBNnTqBHRndsALXDps5yL7zStmKX7TpXILNj/pZ29dPh1hyX
	 46YbBuDL91chEcznsOK5pah3L3R0/SllwiwceWO9hmg5+t/co4G7nppZtEu4IyLTwSWSk
	 QrU1KZpsgy8LhlBEn/Cgd5ifJY1N3pQH2r0s1M1Nxb/DnLrPp1Dn6KaGSmb2kq6uPgsJP
	 8mm3b3g8xYRV8YbPFtDIwqleERHkDTeuD/avpLZkRe9so3WKuppfFX4JeC1nr02y0rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
	b=j86UrPY+LyyG8fx3yPZAmu3/IJX4KX8p96/8VWIXc29rCxBcviipAcHccEAB7TNmSp17
	 zVdS8vW2y+LqkZsvSFVAKEK96jtvdayR9vb5h6RdVUypV/fZRSKk3o0Q2+ldsJ0qDe6vO
	 lXR7RuQiaqzpIntlJGtbZoSGEbt/j4Q8BLZA7z5LzIB1qp7VYE9xmoodkHaA5CKgCaE+b
	 fqShZ7r2GC3x1BgsArd6/qlyag/iy7D5oTJZEPVIEXA1d2BvqnVycevPi3jck+6Vb5UMG
	 lfU/bOFDuFtlv9WVidfg7ZTQghE/CetMZ5AzAI0MaY40JL8lth+UlJ+1gEjPNTEdIzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIER5CrT;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADE660A3831
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADE660A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIER5CrT
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b467581b98so119184485e9.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206266; x=1796811066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
        b=QIER5CrTLcTK7AoOjN9BJdXt9u22/x1ATtijTIYm8OC4iZZlRVn1oEPROjrUvVLF6+
         wfDmbTdkoV1FqUck485E4tD8wv/eA+T+PKMN6ZiRfKoFR46PLEmWvyWMpO3ezdENtFXF
         brYi5grLxC/o30NMkPE0Oas3vmBCa12QGoOjJzi3UR7fLf/Xr+v+q/Ix/ia+zriDoVEP
         ekRUTxHjbWEyOqo/T4ofnYNFTJhaovQd7xScX9cijTwdtxtk/0Aay6sGdjKbAAhYtdtz
         S3DMgClPhrTJUeqOufCmArZS5Ludd6PlQ1ATHzqvZgrWX65ByHB43EwfBChOzje5Ofk7
         wVew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206266; x=1796811066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hqMSGuBj26UwscbivlLAHNnjUeduQB43CmsZb4rhibM=;
        b=C4vxnRk19+WfL5YLoPzmABI+tXhTNKF4lANvGDDtmXmTZqfyJOmZ/ArM30HFG7ltr8
         97SkB0ag4q3HewnllFHe5DszdvDVtmCRnNMJD72bxrM2hGaiVoGJhEm/GQUbIz4tsAY9
         XpN+MBxex9RdikHjE/YfLmfZIcjh2W+Sla8nfGMvECsn/UzReJFcHud3s0N91OIHzypi
         p6XUaDiwEyfyYZcOdeOIc6nGAZTvRvoQzrntpKgXSZK/n4txD7irzJxJlBvwkJuSZBnJ
         0u7Jnf+ICF6aDm2pHRIoSfsCL588bEvjHf6jR0LIyrhuirhuFW0n92ZepcpfZGe999H2
         nDiA==
X-Gm-Message-State: APuU4Z9BB4gRn+NRBC+n5RBJ6/wRliEokawcW7HCFfxxPI3tSaT62hgI
	LBZTkNDTxm42Yj7yCLwVrq+1PNxFGMqmW7Q8sHoGho+ykFTFvGGhfMgt
X-Gm-Gg: AZFdTZdQmvBjZaq14j7/ffM07bStEjLuXtuzA3NeZfOS+WmmdLegQy8VisFwu2BErVc
	QK+qgJE0GyY2zokXQooxSDCtivs7Qu4rV3r6bm3RSnHTBrE/x5m2rKYkWu4xP2lanUmUFvZQuJn
	HasKKZRqNMRKkxogsct2CSCZLVj7BwBwQgwckLkDCl/l/r3vb1rjaPW5mrIzqRlMW9Ou+scTZi/
	Sm5L7VF/GzGetr0bcXRY7ShGrUrd8mTAHbKLOGDXr15C6u/A3dmIZcSimPMjoBvy/1wl+Ac/4ZV
	qtDZKkkyeTd7EIV2PhRE+LAvhKc1oBSeB69KZliMC1iUQ/MddG7fz2krZtErfRjZfO+2KMlKehv
	VXHp+hQEvw0MuskjdB0ksDDwdbnZHbE7r1GKxsHwTGjRI+yywU6r7urtuRSxunUPQ3GIJ0IRhlN
	SO3/Nss7UjdHbaMn41Y9gZXG8on2k8lwL+edWyCe97koWdzXrGoFfpxOwaOUVk8NYjhatIOud1C
	Djp1/3QYXLpuNQsVdfSR11hr8aXm7FNGI9Bh6NmfydugwJhWm5H9vkwP7GNvbzoDDejhEt18sM2
	3yu41iZU3VORE1BWQsvDsCsgtNSaTEVqoa+qIjkxxOk4St+5dpULchsrMRLx9dH1bOhh
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr760722505e9.24.1796206266387;
        Wed, 02 Dec 2026 02:11:06 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:05 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 33/35] crypto: amlogic: initialize flow completion before requesting IRQ
Date: Wed,  2 Dec 2026 11:10:34 +0100
Message-ID: <20261202101036.116145-13-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

meson_allocate_chanlist() installs the per-flow interrupt handler with
devm_request_irq() before init_completion() runs on that flow.  A pending
interrupt reaching meson_irq_handler() in that window calls complete() on
a zero-initialized completion whose wait-list pointers are still NULL,
leading to a NULL pointer dereference.

Initialize the completion before enabling the interrupt.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index a464a8b76211..18c1edad9475 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -125,6 +125,8 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 			goto error_engine;
 		}
 
+		init_completion(&mc->chanlist[i].complete);
+
 		err = devm_request_irq(mc->dev, mc->chanlist[i].irq,
 				       meson_irq_handler, 0, "aml-crypto", mc);
 		if (err < 0) {
@@ -133,8 +135,6 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 			goto error_engine;
 		}
 
-		init_completion(&mc->chanlist[i].complete);
-
 		mc->chanlist[i].engine = crypto_engine_alloc_init(mc->dev, true);
 		if (!mc->chanlist[i].engine) {
 			dev_err(mc->dev, "Cannot allocate engine\n");
-- 
2.47.3

