Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317166;
	b=eWrg1CzMQc7L1UzQvKNEtgVBeA8YxRTh/yaKiEzm75aex5hd2ZXKguuTebc+oank4qeC
	 7Zzl3G96hfkgOCXmxt7jYY6h6tCEV0kbvDL02uYDK40NEdeDWAY52EsO864j99BRE2cBV
	 BuaF4/O8sfLaIt9v+5oq0/kg1etdAfY6la5VaBwMaMScThrM48fwlsGBtllBmFiBlDDHN
	 Kh0h2m7OneRxa+EqlQslMgNmpl3iBd+TfdlAhRf11c2G3RnApwn6LVUeg09oi0HjT5Eog
	 RRdBbKitQBjLiG6E89MipAIVQd1KOEqNuREwDOZrgq2gc0sAYhX76Ch0aYXI3u19YEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2a/qPLRqTqBa0J4GaI2DJ6xxWJMpAc/J7ksXriYY4Oo=;
	b=tZGc6j5VLIvKy6w5xy6if0AoDJjYkDcMHCOQWAnCSWGiwDIMcWDfGdsshDQt14lv2Exw
	 0B8f0Fk0f0fRKj3dq7ecglk94Pm71AqRs8BjKfQBzvYH5k+nbkRJxSZ+Q6smnRQcPMrfY
	 hpa2VB05uC68sc2wjNifbwYdLdcxZbNtVPF5hexL77vZd6gUFRIn6r/uHPYzDDEwanBQz
	 IJc/hoS2vZMSBClJYze8nHHR1+riwt1JUoqUb5vukCAPUKv8/QL8TJKP8uSkHra4KRIMg
	 ijXpFkzTZ6d029SnqC46Ggnw+iL7KrkCES9udv3mvBOzcOCm0HlCI2PdYOCkztd018Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOla3TXX;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ADC606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 06:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0ADC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOla3TXX
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e647b688a3so492052b3a.0
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 22:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797317165; x=1797921965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2a/qPLRqTqBa0J4GaI2DJ6xxWJMpAc/J7ksXriYY4Oo=;
        b=UOla3TXXPi5kVKE6O3ZtgXsLA95lXvx3hyHxTbrgZiXJ4dhIgmecTylZ1NEE7YYi5E
         OV8rXWvrwMNl0DBirorAhLcclswCpBt+w+C28WQkpi68ou0PeeArWHPGYE5CJaLLz7MJ
         M94awbdBytF6b9bUjL3/vKFEqd0XMISOOjIJnht+Q5V3W42BES8JT4GoZ7L97uWYW6z6
         /UJzRrJ3RVQZD/WLGNdTiNqWWF8vWF0J1NNWS/Xu+4Nin8yTWExhlxVOx/PuLczP5y8R
         IUpyt1Hv8ATmA5kHPDc6diSEkol97qVQqqUHF9uR0eSahieDLmIC90xNS3ygV8DTktkj
         AefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317165; x=1797921965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2a/qPLRqTqBa0J4GaI2DJ6xxWJMpAc/J7ksXriYY4Oo=;
        b=Vqce9WI84kdjqhMWzXbivIWW6taMKPziFVR6V7OonUUWbhCsLG1HziUg+4K2AXIQZx
         eZ/ROIednCWr3maEYJ3CxprGfCWErJMCd3oZI2Th1yYWErXsyOoDdLs0rwIhibXPv5as
         2PjMFartf+j7LqBMLGlarckoHOqE/CxUmhCMUZKBdvtJOLyRfzL3bAhNkjRuqC4haeXt
         HZnzmWq8guw4b1SaoCQaDPrWaYNDKirJjo1UhyK69dIx+MrFR8hhJy/3hlN/oVoyfp4y
         /e4//+SvZnMXC5DjYe26w4ZsOrokJfQ1fzP+KnqUZvfk+vBvhejHmqYmT2Lfyfp1GhcA
         tlug==
X-Forwarded-Encrypted: i=1; AL+hErEHM2MR5e3QRcAHxSXhC/nw6LoQJS7bspeUZejeC4i3ZfNpnD5KkIJIHI1JG7pIQMIdxeYTr4IAPXsoiSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAm7/qMdeMbAug5aXxB/G154IqNST/UfyvMcBSh3UgWlUDigIo
	FCvpzPufC1W+sJDAoYbEiKYezUI7prE36xoceWVdd63SmuVOUdltifUR
X-Gm-Gg: AZFdTZd9qjBMtiYa2G15tYO81v/vCczcIeml0M7YT6bpmLJq5lDT80vQK3PtiGzja0g
	jwvuuAjvvoGPkfXB+YK5dPSr2WkMvgGKvNG58lEYw6Pjjyos9u51Cjk2D3B8DPceGXFYOjy1t8r
	FTYPjzbA53JABqhd2xwVjHpg0EZI9OVBveG8RCPvLb2uk85GIzhelJxSUutddEFSpvttFZOE1N/
	0eC8Cw+xxBshvshA3VmJ6VcHCDL1ARuFOY/NXhvgIu3ZQ1qodmNbQNEuV23pM79ugISsPzXP3rD
	ZyYud1SnXjHnB3ciaHzOatpUZH0Sp1248pGRdSJpRowM8Ai75oqcrbmX4OTqh6Yy5LV/8LRE3s+
	dbm+967dmR8deIsNq0vrnIlncSMjDXrwkiN8hyJOnLZAtXyBYM3nEf3h2g03RCgYxEsddP+B2Ls
	PRRMJwnFTRKKZ6hA62hq3Ga76bEUZLrTdTHHtSwROrmCSNrWbPXE4rfoQJVQueSdtE8D7zy3t++
	Qh0CKn28kVe1mD6pd0lgUewyBXSBV9FqgRA6peeYWJT5kIj3kVcdE5jOuHctzkZ6b/7QrTvXbC3
	ezfK0w2WEy2GA3qfP/zxNfXqoo/vJQ==
X-Received: by 2002:a17:90a:a81:b0:3b0:a7b5:c044 with SMTP id 98e67ed59e1d1-3b931c9d9a6mr514114a91.1.1797317164825;
        Mon, 14 Dec 2026 22:46:04 -0800 (PST)
Received: from raiz ([45.251.35.28])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm1893099a91.16.2026.12.14.22.46.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:46:04 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: terrelln@fb.com,
	dsterba@suse.com
Cc: herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: [PATCH 2/2] crypto: zstd - Fail on incomplete compressed input
Date: Tue, 15 Dec 2026 12:15:45 +0530
Message-ID: <20261215064546.17004-2-raizudeen.kerneldev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215064546.17004-1-raizudeen.kerneldev@gmail.com>
References: <20261215064546.17004-1-raizudeen.kerneldev@gmail.com>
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

zstd_decompress_stream() returns zero only when the whole frame has been
decoded. The driver never checked for that, so input that ended in the
middle of a frame still returned success with only the data decoded so
far in dst.

Return -EINVAL in that case, this matches what the one shot path already
returns for a bad frame.

Fixes: f5ad93ffb5411 ("crypto: zstd - convert to acomp")
Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
---
 crypto/zstd.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/crypto/zstd.c b/crypto/zstd.c
index af011de06273..7726d4e294e1 100644
--- a/crypto/zstd.c
+++ b/crypto/zstd.c
@@ -252,7 +252,7 @@ static int zstd_decompress(struct acomp_req *req)
 	struct acomp_walk walk;
 	zstd_in_buffer inbuf;
 	struct zstd_ctx *ctx;
-	size_t pending_bytes;
+	size_t pending_bytes = 0;
 	int ret;
 
 	s = crypto_acomp_lock_stream_bh(&zstd_streams);
@@ -269,6 +269,13 @@ static int zstd_decompress(struct acomp_req *req)
 			inbuf.size = scur;
 			inbuf.src = walk.src.virt.addr;
 		} else {
+			/*
+			 * zstd_decompress_stream() returns zero only when
+			 * a frame has been fully decoded. A pending frame
+			 * means that the input was truncated.
+			 */
+			if (pending_bytes)
+				ret = -EINVAL;
 			break;
 		}
 
-- 
2.53.0

