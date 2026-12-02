Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222693;
	b=djIp1vgYo1yPOidLyp+C39XzHNEes4F65vt/lkgtonSOOac+9V4ziZj7vYimQHdLvMyN
	 fzxaO+TghszCjTWJpfVa0OZSivj+4BR766zManTKbjv3RXCQ+SBjzgYaJWhP8PG+jH40K
	 N2+pRx7+L6eplgQ7UNRSalazSPbgnzLLiWYL7uRd26qdh0PJPhwb0mJ2XDqIVmed8j6R6
	 fT47FpER1+b74eUmJ6noNBnIisWqk9Xa86vVocRM+RODPhI57qCkBBV1LsAnLGZ9ZXGaL
	 UG99kx9qeBOBr5gAwEF3r82cNOEF22bz4cJoFBY/7JjHJWAiDj1zUEqMRHCMpB+0tsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WuB+DPlXs+JDxtm62gyDaeS3juuWkv0dqDBAoCyYu5M=;
	b=GUQO+5IpcOKVdXqz37tGsO0ZZt8SDW0qsw8IBb0sv+xg9TezFiO9Wlgd1FEKCS11adkL
	 G/PcLKp/ZKI0Dj/P2O4eQlUk2D22vHRlSbptOYIZiTsflCOT8qoDt6Zt7OpEXyiisPwE6
	 Ql7p2rTJU6ARrlN1/eg1skB6l8YaX3GR8gh4FFEz+zm3Fottq7sqLKmqDevNglLLWPXhP
	 ZyfO/pjv3e1RKNBQPbpAsldhLVUMg3IgDeUIXvMIAqy7taPuOKOhI12J0oV771y1lh21a
	 6RYFze3YcpjFbygXaLAqCxXKWe9sT6cojykRVRFXBERBJRbczedRX7Q6qBzYZ73H7nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=E+EiliGs;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B861606A323
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 14:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B861606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=E+EiliGs
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4aa5833c263so12576424f8f.2
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 06:44:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796222691; x=1796827491; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WuB+DPlXs+JDxtm62gyDaeS3juuWkv0dqDBAoCyYu5M=;
        b=E+EiliGsiSyEL2YmPsiS+vWiwUB6A0rVfaYGxuhz2xIj6s7KIwUsdElYXmoktqgO6r
         EjSckly+m3kfBtwdrjg/NgcynDS0LQBHRr8Ce53jJC9e/BYbjU3icSJb8Fsj45fKVD9Z
         6o9lJSH9STUlC/iP2+QXJqNa2t2S8hyXoNnvT9MUVFArQIk0+A5EQaBYkZyMGDKiYZON
         QUYLBSI/66SBSh+L4nLr4LG7ywA0h3DO3gOvRMSjI9YLfkDHU+22/yvYtc/zeTxl13aA
         6H2QVDfXI2NBQTUO4oeGuuC6fSQ1+RJg5g3OqVghgv611Rr3B1BIB5wyF+oF4zD+HsCv
         KZng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222691; x=1796827491;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WuB+DPlXs+JDxtm62gyDaeS3juuWkv0dqDBAoCyYu5M=;
        b=IM/HBzlOuuPb14jvGJZZ64l+f7+DwqO9d7p8bj2b+oiOAlcsl2nq0cZh+zdyVqC8bR
         W7/BMVay1iq3COoy6LyTXOMBNIpxR8HArTvYCccL9IUQj5nsqYBJDam+B/d1WjtZ1Rsg
         cW4USA7v4I0f6+LVxTLo6Ih6FkzRYygmekSih8kXTQQeiH4fjy2i9e9+E3pueXH8tNWi
         j6/hv1AvQ5/q3G84uqnFeCMg95cldZ4MDm8U70g8ERLc8iPGu/eKeY4sJo5f4nRVAl/T
         uptb8ATJxsZjJDXGnKQS4TBlzutHZETs4Z7tN1cEPr6yURbXBJFw0Hm/FhudjR6CbLIU
         G/2w==
X-Forwarded-Encrypted: i=1; AL+hErHV3h+x+6TRCt57z/xUIATZdtzx++XKjRJbVUjah6ydzlnHjc9wR9NTBMbvDshvqf/Hx5FOvPepmADkuIc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fHZaRcg4gEtNVC/6ddTWI1B0F8UMaVHsaFgJ6hTl+Ma6gcbC3
	QnWCG0Hv7AMZ5bFC1knGWsfanwV1piGIdkIHJaIAptrKU4nOdnQ9pl1GBLEFbcnjo6g=
X-Gm-Gg: AZFdTZdLzDe+ZozzoK54LkhCglFESSIsuNkSrdkWEieS59j/X/wyyFQN2z91GYUPu6b
	szyQc+BwuL8+2TWcdunM7VccZW3tCJUmxDqn5YS+dPIl4uD9oPsnNLNgF0b7xnRKf3Xj8wQiQdP
	SF+VX82JefHeVJXqPZ15qaJRg10T7sZta97e9O2T+MD9zv6LB7FLwOkB+10bBh0bEH5brIGvy1H
	9WaO69gmIRa5QSBcmXOEqxkdTBNPRijeZIscllnElcu1ZhHM+AGlgTdxndcYjDAJ699Rp9HOz8M
	IIp7u7xr4xhxun3FIfqUidX+qgIR+gg0cPEETZsd9YvL58KDWJno2GYxD5SMVQRJ7JFRQsX/Ogc
	dYODg/jYZh4F1rQX7BUxTQwkmArbcPe23tSBBqKuN887L8852MtYTnFzftRs7fpglozR7jVjLii
	VaVRE3Tqlg/7c4XlbRYyB7CWtPpXyQfjlAcfLpOgZ/7A/ESEE/DReuBGRg/7hUldvA2OvFtGMwx
	Bf7IO/vkHCi+/Wrg6QUEe4yTT6jHKB79POWbR7pmzzZB5UavrhfzHchObaHfcVYFcKK+8bbdfjc
	OZaXV7lGEJqMWIejz5M=
X-Received: by 2002:adf:e011:0:10b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4abb2168f53mr57657487f8f.15.1796222691228;
        Wed, 02 Dec 2026 06:44:51 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm79930333f8f.16.2026.12.02.06.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:44:50 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 17:44:44 +0300
Subject: [PATCH RFC] pkcs7: Remove the [2] form of the signed attributes
 from the grammar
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
Message-Id: <20261202-signed_attr2-v1-1-2147f8a79bc3@pereq.eu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WMTQrCMBCFr1JmbcBM1YVbwQO4LSLJdGzHRZSZK
 ELp3ZvUlZsH7++bwFiFDY7NBMofMXmmYvymARpDGthJXzzgFg++iDMZEve3kLOiQ+KWPO9w3xK
 Uy0v5Lt8V18HlfILrL7R3fDDlCqqzGIxd1JBorNEfsnYwzwt5cdTRmQAAAA==
X-Change-ID: 20261202-signed_attr2-2ce3c1e4253c
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
 Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Vivek Goyal <vgoyal@redhat.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

Hi David,

At Pereq we're doing formal verification work and our tools flagged
signed attributes with a [2] tag.  The issue is that the [2] tag
leaves attributes out of the signature check.  So for example, someone
who can modify the message could change the signingTime and make a
correctly signed message be refused.  It's obviously not the end of the
world, but it's the sort of invariant violation that formal verification
will complain about.

The thing is that it looks like [2] was included by mistake.  Can we
just remove it?  I don't think anything relies on it.  The kernel only
parses SignedData and nothing in the kernel produces the [2] form;
openssl cms always uses the [0] tag.

It's not clear that [3] should be included either but the kernel
ignores them so the tool doesn't complain.

-- >8 --

RFC 2315 section 9.2 and RFC 5652 section 5.3 give the signed
attributes only the [0] tag, and the signature is made over them.
pkcs7.asn1 also accepts a [2] tag, as an EXPLICIT SEQUENCE.  Only the
[0] alternative has the pkcs7_sig_note_set_of_authattrs() action, which
records the attributes for the signature check, so with the [2] tag the
signature is checked over the content alone.  pkcs7_verify_one() still
compares the unsigned signingTime with the signer's validity.

Remove the [2] alternative from the grammar, so that the ASN.1 decoder
refuses it.  The kernel only parses SignedData and nothing in the
kernel produces the [2] form; openssl cms always uses the [0] tag.

Fixes: 2e3fadbf730f ("PKCS#7: Implement a parser [RFC 2315]")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
---
 crypto/asymmetric_keys/pkcs7.asn1 | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/crypto/asymmetric_keys/pkcs7.asn1 b/crypto/asymmetric_keys/pkcs7.asn1
index 28e1f4a41c14..5e57288b4509 100644
--- a/crypto/asymmetric_keys/pkcs7.asn1
+++ b/crypto/asymmetric_keys/pkcs7.asn1
@@ -78,14 +78,8 @@ SignerInfo ::= SEQUENCE {
 	version			INTEGER ({ pkcs7_note_signerinfo_version }),
 	sid			SignerIdentifier, -- CMS variant, not PKCS#7
 	digestAlgorithm		DigestAlgorithmIdentifier ({ pkcs7_sig_note_digest_algo }),
-	authenticatedAttributes	CHOICE {
-		aaSet		[0] IMPLICIT SetOfAuthenticatedAttribute
-					({ pkcs7_sig_note_set_of_authattrs }),
-		aaSequence	[2] EXPLICIT SEQUENCE OF AuthenticatedAttribute
-			-- Explicit because easier to compute digest on
-			-- sequence of attributes and then reuse encoded
-			-- sequence in aaSequence.
-	} OPTIONAL,
+	authenticatedAttributes	[0] IMPLICIT SetOfAuthenticatedAttribute OPTIONAL
+				({ pkcs7_sig_note_set_of_authattrs }),
 	digestEncryptionAlgorithm
 				DigestEncryptionAlgorithmIdentifier ({ pkcs7_sig_note_pkey_algo }),
 	encryptedDigest		EncryptedDigest,

---
base-commit: b30891102b2099aac3dee3ce4cc9b5c0539b6ccd
change-id: 20261202-signed_attr2-2ce3c1e4253c

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

