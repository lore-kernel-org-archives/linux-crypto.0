Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843207;
	b=y8QyJYret3zTZvhakAcrlrluWBUu8yJ0yAplzr0/fqHXQZiUeLPqu/olBVtb678Ng+lI
	 a9oOZzwzdhAXLh/T+OibSwW23d4tybjREr7tTFPMooEE3tNsC2WquwUG4z/rarskmBhPe
	 zN0JAOunQFvkdbMFJULi4Lb2tdsp0/6kkjXC3yhLuSv2TrCve5/GejhXT9jeDAcyfXFXz
	 X/TeHleKK+lnQKHXS19sbze+Aqfp6IZ7AhzZJWR4OF0AiJEmZ7oso1KtYwskg+qdSbHzZ
	 i6rIx8n4oOD9Gi09t60GuGOobD9Jb2zJdJymrow5ktUd2DqdIRwyZP8Jbo+u/2fJ1/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nxUkks8lLI75V76uQZqAEOLSCxvaGgnLA47hDRjdLeM=;
	b=LS8NKNwtRB40Or2/Dry6NMVjd2q9YGsDbipV/hQByeJPFlkeUk0C7Ij+8k+3InFKXk8+
	 I6JNa0vdDloZz8FYt9ykLSaaotJ7j2FCCYQf8PZ/2eEhHgMSAdLJj0MKDa1uZQ4OmXrw3
	 VP8xrzhq84UzoMdvXFSu/GLHtH28lN3tzaRi+uqqECUowOcWRl2YU1+LUk3f9OybDcFw2
	 vMy+7ItlI5Y/8X8qYNaZAwEdOqfbgy3xAnleynXH25yqQSUAMlp1yyaOiY/wkl/suBfKg
	 6p2pG2LiVO1BvBkE0bf40FL91C1wPLm5MmyUEnDcPu+BZbc+mUn/QczsX+xd5j9LXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Buz+sxmP;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E6C606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Buz+sxmP
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab5b0184aso2482549eec.0
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 00:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843205; x=1798448005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nxUkks8lLI75V76uQZqAEOLSCxvaGgnLA47hDRjdLeM=;
        b=Buz+sxmPH6gbWc/4YHAUjqCy4vNczLqCqDxMUq/QUNW8Z/40Jk+XxDaW0+3HxcI0bd
         KFEhiGVN2H7if5p+FTZGcnLPac9HwzQn7vpiiMiZCdxD6M/2Lt+HT3qyxWh8/pWXQ6RJ
         3lstXSOWZ4xolltOv99JoSPYcNFU7UmKV6aadWlkarlHthuF2zw1xIlyS0/ZubxckA7h
         nzZDBIQyNAtMYc2q6x/lqcP4m1fb9PrRlBH0e/8HZ7FhGAjHtV/o8UBAlqeShqGfYZku
         RzboLLR5HyoaICTM+QyAC5IV7VFPWD6+kKmqVRk34McQH2/QvufA28YuPqg5O06y54sg
         MxVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843205; x=1798448005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nxUkks8lLI75V76uQZqAEOLSCxvaGgnLA47hDRjdLeM=;
        b=n2b6cJncjl/Z8GlXl7qrFLgx+bEByJQ6z3eQCArRpDZo8g32F3quJG/AoscwiJzh50
         duYZu4+KiBwS0tTyJHp2FBd3a1E2D2lZ52KRB58YG3zLvTzyOkNquCn/yHa3mBvL+m14
         m6C7JKvyLkrsN8SJejqHU2PIOWG3I22O2fBL2J4v95ZmcBmEa3It5V5+evs22Q65P9sh
         4iV4MP6FnYNtRMPUTEe7RLIs6TX35aUeBxZApKiyKKxS/ULEu+KUr1BfWFemzOogO8H9
         rrPweDuZ+t/SoS1y1nyj2z6zr2AsfrC+KpO/utbKuJ9tWKqFZkpgh6JezbkcdRRy068a
         VgfQ==
X-Forwarded-Encrypted: i=1; AL+hErHnkqlzeXFaemkYldrLwQF7yZ8UwjkXf6zNtBa20faMJr+e40sjyIUL8rIp4DnOXOE55hCo/xi5T1LkzoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFr9/xtQtnIs/m/9PIy9Q9TzOgQftME07RN49XaV7iTKa07hWU
	2Q98BxjhpIHhH3zleG2qnlLqs7em530UwM5eBD9EBRYbElIk1tf2Sv2S
X-Gm-Gg: AZFdTZei5eby3ij8hw5l3ZX93LdSV9gapObO0mNskByvuil12VPbk7Q4ECjONlSLi1e
	/zolwwKO8+5wkid3lGXmFcB4BRRYIyzu9NE5cpBzMFX3VmE0305JqDQsh6IhWI0RU3ogLS2SkGQ
	bgHKVDK3FubHv8q2Xq4t8x/4mTreTwtTMgpYsIitkm3zMTtIwEoqheTf4qaeU71QFAZdUqMD9Zm
	0S9PPDUdIc2U9Ns1kMB7JZJVaOvZZ6AqaH+GjluEDSn2eWcrAOJuLeK62iyApkVKEQZHgMBIwRF
	8TFyTZYVOT/8mpdP8ILQJwzwTKVEcyjjsJ5wk7CJs5pN2adKf7jNjzTP9jYW1O7Dj4CCpoax3v3
	R+vx1tv8gNS1c4lKAuCbVPzd1QkYyeRnp3CUKpheowacJiltUvOcxxXsVc1ZgZHhs925F+joPSC
	jGfvZROUNP9lw0Y5xbfBA/2egscryW0FrcvMkRpAHYS3LFyFdneDixr1qe10y1pADljt/Qtk8uR
	grQF21xeMSn6z8nudxDTDt4+Gw0kkEe2ec4yG1w9IJgEj2INg5d+XT740DmsW4fPtNjPD8X+EOx
	VNLaGsb7qYlwGacLgzR6BtZXzuDFERxQT+b8jXcZ4JIi9yxl2OSxew==
X-Received: by 2002:a05:7022:b15b:10b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1c1506b535emr6685213c88.28.1797843205219;
        Mon, 21 Dec 2026 00:53:25 -0800 (PST)
Received: from raiz ([103.219.206.67])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm26818040c88.11.2026.12.21.00.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:53:24 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au,
	terrelln@fb.com,
	dsterba@suse.com
Cc: davem@davemloft.net,
	wujianyue000@gmail.com,
	suman.kumar.chakraborty@intel.com,
	linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: [PATCH v2 2/3] crypto: zstd - Fail on truncated input
Date: Mon, 21 Dec 2026 14:23:04 +0530
Message-ID: <20261221085306.17907-3-raizudeen.kerneldev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221085306.17907-1-raizudeen.kerneldev@gmail.com>
References: <20261221085306.17907-1-raizudeen.kerneldev@gmail.com>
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

zstd_decompress_stream() returns zero only when a full frame has been
decoded. If the loop ends while a frame is still pending, the input was
truncated.

Return -EINVAL in that case. This matches the one-shot path, which
already fails when it cannot decode a full frame.

Fixes: f5ad93ffb5411 ("crypto: zstd - convert to acomp")
Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
---
 crypto/zstd.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/crypto/zstd.c b/crypto/zstd.c
index d4e64dea4cc8..f1ce1c1183c7 100644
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

