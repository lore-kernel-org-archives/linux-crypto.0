Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702480;
	b=NJw27/14ccVf6Gw3jse2p4HtDpwIJSh+fA9etEbJBT5QmHf68PP+4fxc3RhE2wwH2blh
	 9V40aPkzs8ejzdFzb/DJ5nQKjD1LG0uSqRnM7oCwDOpDQtsmxCTqvEyrmOCK+4wVHe9/R
	 uyzvVMZ1LE1JKimNsOp4XST7WEG+0FocTE5+tht8LJl3BmWL7x7fojrXpD75OdPB7sQo0
	 vKEIgUZ+jILRdhhAkUQ/yPFD/lUoAqvtz9qHMEdvpfJ17VvHw+Sylp7eGgbNY2Ca2n/2f
	 OjST4IqvR0ljdoG/h7YYuXvldnG/eHgcPoUSQ5nwF3QPhhnYhuxXT0wHMYJSvXt3fJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tu5nGp0UnwFw9Lo+Ghq8wkrtW/lENLHtjjft4z8yQm0=;
	b=rZbcCgAR+1aUs6tmbOzafGGRLUBZCanoj0OgiNUyu1Z9Kr48KZehRBTNVWP3hnwuj8Qv
	 8EruCwanV4XWy+OBcasxhmAAmY4fqhGbpM6aq4H8l13pz6YpEFDh8Jmi/n/ZGcIDdhTBy
	 vZEf8/oH1ir+srTNOf8C7mDdvYKUwXJMjRFoWxJvu4lCupISOOO13BnyYKQrUVmG+tWF/
	 hLOpjUtKoNBUMPd3P144GSNxWRMGKI9R9xXuUMO/SVZt4JXLwHrt2ccqjiQiYxO/JQzwl
	 GERq/r+2vcypPlOuaP4KECk97IYJam9zakl4net07frFdyqktlLURsjcOPhFGQHRuag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKlhTa6s;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4FE606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 07:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKlhTa6s
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bc686a79fcso807664a91.2
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 23:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702479; x=1799307279; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tu5nGp0UnwFw9Lo+Ghq8wkrtW/lENLHtjjft4z8yQm0=;
        b=zKlhTa6sb7SKsV5V8xbmz31tDWKuUWrEheRZ9Gubv48MyOpGSYIAQvtr/M7HmNxo7N
         qzTk1UD2SoIJYbCn9++fyCEE3Ji+A2BWYDGnvq7VDcoKR4U/sig0KpQdO9JIaL6R1ExT
         Trl3dxa7FC7K/xpLRdG8stZtCdKH+rBZJ1HHVvzcdvgKTzcnwynuwaBWjFE9p3/hY4xf
         Lk1pf0Ey4a7sy12UBEmqDI5DRqN/ygDRbfrlnHtRc0k70R+NXlrOF+F2DzyZqgmIDrNx
         PgEOInq1Ll1ei5bUy+LtHUyTK6T7j+VXYc56gYm9nnGlONqmj7sFktmtcFb3dFPq6X9E
         GV1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702479; x=1799307279;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tu5nGp0UnwFw9Lo+Ghq8wkrtW/lENLHtjjft4z8yQm0=;
        b=Mwj0pH/igFpOrmDjhdegXyfdI1uYqcff4kLWax3ffho8xUvQ1zh3iMV8YMcb52wqQE
         +7ik4drX9AttodsH2Lv+eAM8Ux1l4y1PTPMTAN3xHvh64gbxrItzlgz++N7iR4ckJ44N
         o5hO2+4N16TuJ5I8jZCZUsN2ltp66g6/Liy6rM+fxPsBbVdJE32VTK1MO5+D0+IOryvX
         QxxJAYWQDKEtmDlHcig3pKWPtSsqre1iuEVTuqEhWI90OVwXRIggQTOw+KWu/069DXlq
         JjM45eeam3JBD7MuoH1LWOuRRY+LSuYQnLsL50DEiOA5YN3oMbiAHVNi4fl052l71/Vj
         +9ow==
X-Forwarded-Encrypted: i=1; AL+hErGI7ayX/BUAu0aweRMq4MsjEhoPxMm4jNrEu1DUvdJQieLLvCtMhK8r/o8C2/jB6684iGIXf6bV58lRH7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6affkK53t5cs26Sgp0Wr1MkQAyUsZttme0VsPZsLEfmewzQoE
	FdMIH+0+4/mBgbKKDKOpm+WhnydHiQndBK7IR+niapwxlV7WYBaB9hItsMbKUraw
X-Gm-Gg: AZFdTZdrmcV15GeoVtPauhSrT41hS91zrvVuZI+WFPgF9Zc/9f6z+uALgKJa2oXyjmW
	MR18cfZK7c+xxnub05H7pW5A682oDHkrGpwkbBYcRkvWuJIv0yukslwgfDNx5eAA1XP25eMqQS+
	fDz6PVskXrQptKoKJnLGNCC6hY/CE051MGZqFJ49+uaN9h54uPxqVRm0P5D/toDz+18YsbV7e1U
	+1Gd53y/10p4sq/U5VH5TDaGh6kBab1rFX/Y9eDxHvItvkFvROmHXI49uEbYv6duTFWUU/xoOSX
	eqp2HflTs/m0mGV07PukMN5hWt6fw06OkjaJwtgF0qwZCHK6qTiCkRj8P7W31vZrLEQqWcAr+u+
	ykVvGpi9+Cl9qjKgrTi5kv3achslFa1dLoavnnkBC0LpkSsuY4Tr2YCzEv2JfQDxBqe2BB3YbYY
	/kzCyN5T5LNFSVGARRzA070wENPumpq0LJBbqEYhKHo57CV7J3Owq1gKJQ8BiQO6lB7nFqrpr86
	80q/nYUjB/m2zHB+Q4szVEN4nShPrwp1mEkdF0nmPDl1AogArIqE7GoF0/BOUTH6v+kmPmU8/Ee
	W3oX+J0n8egjeDH0GOv6I1SFti/12+mpG2XPpIF0V0/97sI=
X-Received: by 2002:a17:902:dac6:b0:2f4:990a:ee19 with SMTP id d9443c01a7336-2f77157da4emr383434805ad.0.1798702479428;
        Wed, 30 Dec 2026 23:34:39 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm171869415ad.5.2026.12.30.23.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:34:39 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	David Howells <dhowells@redhat.com>,
	"David S . Miller" <davem@davemloft.net>
Cc: Stefan Berger <stefanb@linux.ibm.com>,
	linux-crypto@vger.kernel.org,
	keyrings@vger.kernel.org
Subject: [PATCH 0/2] crypto: ecdsa, pkcs7 - Reject empty digests and unsupported sigs
Date: Thu, 31 Dec 2026 15:34:32 +0800
Message-ID: <20261231073434.3134071-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This 2-patch series fixes empty-digest handling in ECDSA signature
verification and closes three gaps in asymmetric public-key and PKCS#7
X.509 signature validation where an empty digest or an X.509 certificate
marked unsupported_sig can reach the underlying signature verification
algorithm:

1. crypto/ecdsa.c: Reject NULL or zero-length digests in ecdsa_verify()
   before invoking ecc_digits_from_bytes().
2. crypto/asymmetric_keys/{pkcs7_verify,pkcs7_trust,public_key}.c:
   - Prune any X.509 certificate with unsupported_sig in
     pkcs7_verify_sig_chain() before checking self_signed.
   - Skip verifying last->sig against the trust keyring when
     last->unsupported_sig is set in pkcs7_validate_trust_one().
   - Reject invalid or empty digests in public_key_verify_signature()
     while preserving empty-message verification for raw ML-DSA and
     unprefixed RSASSA-PKCS1-v1_5.

Tool assistance and testing:
- Code review and initial patch drafting were assisted by an AI coding
  assistant; the author reviewed all changes and verified them against
  mainline commit f69035c81d74.
- Both patches build cleanly with W=1, pass scripts/checkpatch.pl
  --strict, and were runtime-verified in an x86_64 KVM guest
  (CONFIG_MODULE_SIG_FORCE=y, ECDSA P-384 signing key, CONFIG_KASAN=y)
  for both keyctl(KEYCTL_PKEY_VERIFY) and PKCS#7 module signature
  verification (including valid-signature positive controls).
- Not runtime-tested: empty-message keyctl(KEYCTL_PKEY_VERIFY) paths
  for raw ML-DSA and unprefixed RSASSA-PKCS1-v1_5 (hash=none) were
  verified by code inspection only.

In accordance with Documentation/process/security-bugs.rst, a separate
plain-text report with reproducer details is being sent privately to
the maintainers.

Li Sheng (2):
  crypto: ecdsa - Reject empty digests in ecdsa_verify()
  pkcs7, public_key: Reject empty digests and unsupported X.509 sigs

 crypto/asymmetric_keys/pkcs7_trust.c  | 3 ++-
 crypto/asymmetric_keys/pkcs7_verify.c | 5 +++--
 crypto/asymmetric_keys/public_key.c   | 6 ++++++
 crypto/ecdsa.c                        | 2 +-
 4 files changed, 12 insertions(+), 4 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.98.0

