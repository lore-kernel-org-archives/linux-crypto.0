Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071061;
	b=z8IrLRYT8mYLZGDvwXhqqB318aJACPlHi+DBOTmu5TCUVtK9/rs7+TWDyMUDll3upObg
	 lYe563ccEuJzUZ0obxsaxNaCib2TyiPCpQxof3ROUQBFIq6hwLXzqDmU1eBVU187lZ4/3
	 bDUf0gIDT9o9zBV01Epkx8zTFa9JGXdp963UYKy4E6QLE3T5l1x218rD1n28hZeih0tT+
	 Oy3Xb16d0Twoll3Y0kRXIvNSwmVs/bOp244XCWkotnZqReb+07l8J3ETXUeJvJp7q8M6M
	 QELe82qrPTWGT4h4G1TNHbUcGKl5cyjZt7n5JBPE4ZSaaKOiBu2CVd0Kt3bbM4LasDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+fz2DmYmLGIuFp6rOpjP9YQMNq7mgAxpk5rXhVaCThc=;
	b=gG96djLnGqbTNz3+XyL9HR7Gh54EIxz3oNY9XDJ2XsCyG2OraMp1X5dpuwJJeSalZA3a
	 PxjUzjSGW+0KkMctITdWV+TjBUZqq3IGb+jSQ4V2wlBO5+4mK8zhSJ0lC1bwPEmc7bCll
	 TktxNoEen+RtccYHXmZbvhqxXlxGjygYG/fKh1q5PYlzndhgVGrrAcIaLVjumd3BpkMPf
	 hdCxCEpKYHHVGz7drqKptsiqCsr/14Dlwn3+5ShE7OLbsQRY654QpVmMLPckmIRkrqux4
	 auX9FsL1vyy4KlDeOh8NZp5BOppGxr4pn0czOFzLSIWuigFlDtABvfH/R0iiqriIenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=J+ZePiG0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4699D606A32E
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 10:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4699D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=J+ZePiG0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so12703375e9.3
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 02:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797071060; x=1797675860; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fz2DmYmLGIuFp6rOpjP9YQMNq7mgAxpk5rXhVaCThc=;
        b=J+ZePiG0cAMhPlJQjB2BI/3XLdQqFCrnbxCRGmwBo6TUXtDDvkZQpjqlTpcwPtrFhu
         PSikSp7V8Lt+47fWnBd9iWaIJX0kK6E4/Hi/ayxaKez5kNA/H2bqYNBIxzFoPT7oen+r
         OM3qABiHrb+vTG+zw1e3S84UbVPLdFpO8bihXk3nRScERvgDYyC1OYGwJijmPFuds+Kw
         urGEdbQ9mzUcgF1yKDKU9qpXEb0/FQFZ5Cg6Y6PbFX/M3/eJhguvBZDIvvnyukKlInw3
         BuU04GAgxNxjMf97jO2wBnGJDmy1guPFQSC4aEL9e6gImiadtEK4DyKZ6qosUNkraaMH
         cvvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071060; x=1797675860;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fz2DmYmLGIuFp6rOpjP9YQMNq7mgAxpk5rXhVaCThc=;
        b=VDAA8yfoZ8bs6NIr5ny0XIP9bgegVjiki3ScHp42sSrvt4o4Ucco/diE0TfI4XQ+en
         czyEK4cMeAak0GxlYf/HwSUk8fTLWNlda1hzdi9iazjPEa6a+CYi6knsYZvBioST/Pdl
         oNb6wJ7Htr4SU9HSnRiUzVDriopMyydd8eqAgNRf6DSInECPBTmn54daTQFREyoWWEgc
         hEKjGWcEIb6MQrBlZ9boF7hZtaDNZqX6xhyMfJA2/IcPYfb7WyrromSC5tmEC/i29v/w
         kk2cEgkIAUv7fViG9kDXVaBEWil1av+Ld4U5LiQPo9AETR0JkEFrX8n3Pn/O7GAY3XCE
         pENw==
X-Forwarded-Encrypted: i=1; AL+hErE6KSlTwjyJP3kieV+26LRmU+FhOu8U5FoxnaUE2RJZEtAJJFmSuXcVOFcpEWIVc9wazmxbB9a9/m6/bIA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7MeSSztKw7ap3PdtU2oduu7jpt2w2aGyJmOdQkifn8tNO4DHU
	F0kIUnn9JvNZIK6A3JrAxl5t82Qm5I/BLul5xnwtsWJwL3NBS5kkeHv2c5EfesBYTxI=
X-Gm-Gg: AZFdTZdVOxVqWRtYtptOT0dLuaEyRpb516IjReifF53re+OcQVUvTxQuLLlAV/Tc06Y
	7Ht8RqsJnh77x6bx/i//Ou4yEj+vVJe9w0+Xa6WyvuPbEDyA8gF7LcicCpJvhGLfEmPWnMBRft+
	DFiijOQHvN10BRkKfBm1wMP2uAKLGZwq+380f0pAoCh2usmi9lXwLPcelrhjMp7SwR9vjQ2o0OS
	lPS34gT3qs96L+9sTloFnRPJG1sIE/kZk9l/6dyWROOWZpU3E7XbLkR6LV7GQvkAzWOrQUDAKVU
	F3YnoiReoheL0jKcxhifPQbmjHzZV9dGayty9qGr6wI8b3kCYlTw1844aGQegI7Ha7quorJ9UcQ
	qi6W/C1F6WhzbMhdALTpt9AiUb5dEKGJwmL1lnW3dtFumNAh938JiaFkXz4U/mhFs8C1xwAqddH
	wvtdcYzC2wFo0nzTeEmCq1tXw/Vw9MXaZvxupvt223LeeD6RZM8lg5+7+kz3FTajJoiaKcIM5Be
	EC9CvNjm4/KMo4gpDjbdgiBLJG8K7qmPfNmOZpKFGO+l3pSm5Jqygm9w2BYf+aCIT+urT/fUxVr
	XFbkjb8864dghJgnRR1X
X-Received: by 2002:a05:600c:4f82:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bc368ae882mr13187945e9.19.1797071059459;
        Sat, 12 Dec 2026 02:24:19 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e59sm11136291f8f.15.2026.12.12.02.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:24:19 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Sat, 12 Dec 2026 13:24:04 +0300
Subject: [PATCH v2 4/4] crypto: asymmetric_keys - Print the correct offsets
 in PKCS#7 messages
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
Message-Id: <20261212-crypto_trivial_v2-v2-4-5102e0810380@pereq.eu>
References: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
In-Reply-To: <20261212-crypto_trivial_v2-v2-0-5102e0810380@pereq.eu>
To: Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 David Howells <dhowells@redhat.com>, Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-crypto@vger.kernel.org, keyrings@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These messages print the wrong offsets.  The pkcs7_extract_cert()
function prints the address of the parse context minus the address of
the message.  Both messages also print where the element's contents
start, not where the element starts.

Old: PKCS7: Unknown OID: [39] 1.2.3.4
Old: PKCS7: Cert began with tag 04 at 311626400
New: PKCS7: Unknown OID: [37] 1.2.3.4
New: PKCS7: Cert began with tag 04 at 57

Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: Subtract hdrlen so the offset is where the element starts, and fix
    the "Unknown OID" message the same way (Sashiko).
---
 crypto/asymmetric_keys/pkcs7_parser.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/crypto/asymmetric_keys/pkcs7_parser.c b/crypto/asymmetric_keys/pkcs7_parser.c
index 7f00e45a33cf..69e3b5e796e3 100644
--- a/crypto/asymmetric_keys/pkcs7_parser.c
+++ b/crypto/asymmetric_keys/pkcs7_parser.c
@@ -232,7 +232,7 @@ int pkcs7_note_OID(void *context, size_t hdrlen,
 		char buffer[50];
 		sprint_oid(value, vlen, buffer, sizeof(buffer));
 		printk("PKCS7: Unknown OID: [%lu] %s\n",
-		       (unsigned long)value - ctx->data, buffer);
+		       (unsigned long)value - hdrlen - ctx->data, buffer);
 	}
 	return 0;
 }
@@ -445,7 +445,7 @@ int pkcs7_extract_cert(void *context, size_t hdrlen,
 
 	if (tag != ((ASN1_UNIV << 6) | ASN1_CONS_BIT | ASN1_SEQ)) {
 		pr_debug("Cert began with tag %02x at %lu\n",
-			 tag, (unsigned long)ctx - ctx->data);
+			 tag, (unsigned long)value - hdrlen - ctx->data);
 		return -EBADMSG;
 	}
 

-- 
2.53.0

