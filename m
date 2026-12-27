Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414278;
	b=iiRegbSrE6t/g7FArW6+mNfyLkeUptrOVuOJM1aLDYby3xv7YHURNqRWJNqdaQLWw7Oe
	 aTG3Z1G1qAP8D8sAGzkpRRXfQTuP4qAIfRnlTrPEAyIBPYuZg3n4L6Moz70VvHV2kckTl
	 esenC5BAVdNulDTXk36eeywwPZvDSeyHM1rSDIFUWNQycrJTzjV9YM0RTBKaHl5VVfcz/
	 9rbWfC4fop35j3sDNNUqh8dWg24SrO79pzpfr+BqoSq3pyTdllKO3uo7vDPV0/2604jyU
	 prvQCq4KnvwmYWwnlZI99t2sACCoD+u3zyA7z9wV7ufPwCGu62cRSsHgxOTGo3LJBXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414278;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OL71ccXUdL7Zs90lHtkUzAXXNQDzve2YUWAaT7wJqh4=;
	b=2LyJ+VG9y6429xJktN64E56427GdSHo9HBQb+nrfXsWji0cV1MwXYI+SaMpBYBnKUaLP
	 B5w+cUFXpHZF0NDUxAUCwSnjvniCgNSofgaIdLv+Z8xLOzxaKG1o/g3khy5ZBWGMS9GV4
	 6Nqb/yKUVrv4moiLZT7McJCMeOOASwaW/g4Eb80MVY0tC/wYjicdu6GLejAE1sh9zyUBO
	 u94jjMFUBL4hr9fyMGawWnXzYAMW8fvf/qUwgJRBuGpH5dkvgUOGdVkyBPycNRwGEbpDi
	 sMNUwznKXY5gOVIrSVBhF6KcQlQ5vHZyI+Tuik8ekcgqSZq5YwyaSQstrohTOr2LfFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=j5OAkW1E;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F19606A32A
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 23:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F19606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=j5OAkW1E
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso1818102a91.3
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 15:31:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414277; x=1799019077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OL71ccXUdL7Zs90lHtkUzAXXNQDzve2YUWAaT7wJqh4=;
        b=Wi9oUSw9/kiBDdL29iGpE5dTZq/Q3Ho3vzx7kZc8CnppPgHebr+hzevv4zMTxYzjL4
         JviLnabBMr2Cf7Fy5tCNhgS5eVhAJhHHi7azElnuq6mdQ4DBSJ4c9Y/idDcyJMOL4vF+
         ZPbk62EqFPvQTD9qoovkU3aZJe/Dy6zB1WVtlplUuHU3gVv1qpU4OFy1S6pBYkiN5U0y
         wvKruJ4PVODDOZqvnZP8EW+9SqbRH2ff1j5zHYzZHnF/r8scQw5MLoqO+L7LhjoXzLu9
         JgPKrimAJ3UVu5UrI7srwIXGmoR/JxgprXcYr48pL4F5gQTcP0d6Uox7IIu9rSV1Pjct
         giyg==
X-Forwarded-Encrypted: i=1; AL+hErEoLVhbcJpOr22YEzh8+FF/A2oIHitOiE+RXvMUO5CxNbBpwyrbbRqHfQInuedBSkelvsapdepedS2REGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uELV6NYzGc/E27bW7JghoRKQfuAygaAnN7Gug/ujvVbVUE66RcR
	C/4WIhcINwUc609OJBf454HkbxB659dKB+s7hWvGH05JqhQF9D1EqBKAywBDcmI9Qbd0rESw/B5
	ZkYT2vw9AHGMhH/k6hMOXP1QnbayizA57nMNQwEE=
X-Gm-Gg: AZFdTZdKfFNztVwv8vtg+ktK4aEdoQB8S3PrzS/Cffa0KPsCL34Ethk1u1+UiYRPdZ/
	JRSUszbTbJLSxkZT6vtjmYLldASqFWTm7/aVhtLAhBnihJCrrbb3qR44Jba7IbShr+Sk14nCFl4
	2LB5Zp0LOcMM+Eq73QmB9nPOAIPFBzVZbN65nY+4P3SzrjKGVxcdzrj5WHpW7l5Nqli8bP/jhEq
	9MlGp3xHg/h/2hLiZX4o5WOcKrdRxlyDHQ+krjXAPF4AYn1oLMneJc1HRNjO13ZpcykBD4SBzdd
	McmkPlne6+wsXbsSA9ge2cpCw6595xva0DlIIJPS+PmA2buQDXyEgpcz1AsFkiYNgYUAY6EcRhB
	/TPK90dh9lay3
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr10276911a91.20.1798414277108;
        Sun, 27 Dec 2026 15:31:17 -0800 (PST)
Received: from zx2c4.com (mail.zx2c4.com. [104.131.123.232])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b6ffc46fsm18282428a91.1.2026.12.27.15.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:31:17 -0800 (PST)
X-Relaying-Domain: zx2c4.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zx2c4.com; s=20210105;
	t=1798414275;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OL71ccXUdL7Zs90lHtkUzAXXNQDzve2YUWAaT7wJqh4=;
	b=j5OAkW1EBN9tZaU0mmjWh/O+UV+910ICLB+VbDs6G2r2M8YyAp6C6bZx31SMK9rRLKwWW7
	x7xRiTB5hieOe14BlqhwFaQX5kwr3219UYBPGCtghPDyZ7dTKAFzKQhcAjVg7f6pmwHUIJ
	RS+ytQHikS0GaVrHHrd/jDgAqDnz8TM=
Received: 
	by mail.zx2c4.com (OpenSMTPD) with ESMTPSA id 923fdf75 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Sun, 27 Dec 2026 23:31:15 +0000 (UTC)
From: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-crypto@vger.kernel.org
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	stable@vger.kernel.org
Subject: [PATCH crypto 1/3] crypto: x86 - require SSSE3 for PCLMULQDQ GHASH
Date: Mon, 28 Dec 2026 00:31:02 +0100
Message-ID: <20261227233104.250660-2-Jason@zx2c4.com>
In-Reply-To: <20261227233104.250660-1-Jason@zx2c4.com>
References: <20261227233104.250660-1-Jason@zx2c4.com>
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

ghash_blocks_pclmul() uses PSHUFB to reverse each input block, which
requires SSSE3, but the initialization code only checks for PCLMULQDQ.
One probably implies the other in the real world, but of course it's
possible to make a frankencpu with QEMU where this crashes. So add the
missing check.

Fixes: 0e1227d356e9 ("crypto: ghash - Add PCLMULQDQ accelerated implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Jason A. Donenfeld <Jason@zx2c4.com>
---
 lib/crypto/x86/gf128hash.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/crypto/x86/gf128hash.h b/lib/crypto/x86/gf128hash.h
index 6b79b06caab0..1957cd698c12 100644
--- a/lib/crypto/x86/gf128hash.h
+++ b/lib/crypto/x86/gf128hash.h
@@ -125,7 +125,8 @@ static void polyval_blocks_arch(struct polyval_elem *acc,
 #define gf128hash_mod_init_arch gf128hash_mod_init_arch
 static void gf128hash_mod_init_arch(void)
 {
-	if (boot_cpu_has(X86_FEATURE_PCLMULQDQ)) {
+	if (boot_cpu_has(X86_FEATURE_PCLMULQDQ) &&
+	    boot_cpu_has(X86_FEATURE_SSSE3)) {
 		static_branch_enable(&have_pclmul);
 		if (boot_cpu_has(X86_FEATURE_AVX))
 			static_branch_enable(&have_pclmul_avx);
-- 
2.56.1

