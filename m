Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702486;
	b=fcLxy0f0K20KDf+dcRhT6o/LReBO43nFG08J9bPre4zSpLzygk6foGlQGr/Tj7PlPtGq
	 iJyuBzCN0ARiAa4DaAu1M/KIMFZJKuJeHyjjTkspidiJnzXQ3wPeGTuL5xf/Iw6SbsSHH
	 LkZ4Q+eApyfXIhmd2kbxd9AoRrytfZUmtMUH8hDOCvsRugjN/+zeoo1eNDvE4qjQf9j4z
	 l4S6cYNYWgw8uPhjqL4Dx3NyGGQD2gXbqRkbrXk1hOd5cP4Yk2Mx4p0ym8N3zSvWQf+n7
	 fGCTHki8sFa+NkfS8T3aEDmukdcndr/HZerdOxr+iwqI/unFreW6CgBi0XNd7BbYvAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=omz5j2v/e2oYrmvkHP37KCjonwEr97BUi43SYp3H9jM=;
	b=fLFcKd3cCZBkKM5qgUqOmtKQVL97hIO8Cnk8hM2SMI/aD91Cj5NF6RB3WCVwGO3eXooy
	 wiMpdZtWgkEmU7hOQ2y2SwZu2EwaBPzW11FCSYkabogfukgQHuAE11x0IEbVYXscuJeXj
	 2CMruFe2VmI9Nij3f4eyLCeRsAxMYIzOo0nfUva3Y51l3uOkoSgrnp7rkKW1ag0Q+Jp+M
	 PjtRdXHqMs7kpSANTj6Dwry73yU4y+ISQ7G84Gx04iLZibS76IgzGjU0YP62u3FAIKFn1
	 WUncwggNOVMq6Pzfw9xWos42N8SIDT+9XGuT5KN5iTUHAAVbTQZOIZ4HDVPv6siBw1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mg7D0Bpj;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7730606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 07:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7730606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mg7D0Bpj
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f71ffb62ffso7556365ad.3
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 23:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702485; x=1799307285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=omz5j2v/e2oYrmvkHP37KCjonwEr97BUi43SYp3H9jM=;
        b=mg7D0Bpj/BsImxqE8gVWZKsx8Aoe/CNaubYPvWH9H7xb+XJuBZ/0oZHlhQokaX5eOf
         vG7bYQos1XgTLzemqFoonZe3t50Pn9s/KAC031RGXc02o0cW5D6tA6QHfTsdyk6Iy/7a
         CeDT183wLQXmMY/XwV9u9D5KOSUxXGYXcSUl/5in+VjNDls4WPwxGoss8Eqw9kHxb/ne
         IrGOgNl1u6LS1ZVDB/hhi+CKD81aEfwZR6yfNaYRYuxuuHjvWD/t2hNcF2kiEaKauS9G
         9JGKvBSrv3v4S0tjgzUxpbMrI9ylLxGUno4WqGDYJbrJzH4VOuvkVSn0RDNiQrWZwsXf
         SReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702485; x=1799307285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=omz5j2v/e2oYrmvkHP37KCjonwEr97BUi43SYp3H9jM=;
        b=bAMOX/mLKyF00QkQ16p0roE9i5uAzRMXNOq5ErK3uGfBsz0aFkUZcdq0xMl/H/BbO8
         IR8oSYX0Kv25BI3D9Q29UEdIWJGJetPzlzarXdgFTdGvOPhjupLP8sU+YDpq/eRH0nzu
         r8XnOxkxG2CYtBFHRba81VybwlXy/2HeClEr0708VW60b3HceCEyWIrmKBgGNj/rCBrn
         JGfhVcgqrASAD0tAgY/qEXQvRsTMTfuJeWyW1zmFSSbT/SaJrCycMY6NGwaiAxWWIdMF
         0ApkloyQGBA/hTF2lkYKkJZ6GxE678luTNhhGf/zjhD0rep6NzENgpEwED2wX4G/vCqp
         CJfQ==
X-Forwarded-Encrypted: i=1; AL+hErGx5Bq6tR7sO1y62mU6v/kqBR5Z2FOhL7QrbATEK6rbIJYIMhx9wLN8Fh83qZbgaUBZ7oHV9kfKq4mhVL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcCTE+CZL/h7aFZc9l6Rxi8XNOdxYJLpDs4aYoVX2BzyU4tjgp
	TcfdtxnC3c8vRSJ1k7orwjG7dUUGcNtb5Zkd8py9X8G4BK97DpDRa2RW
X-Gm-Gg: AZFdTZcqg4Lw7fYlUDrvl4fyhqo6p+WNv7yeHJqEaR0qYXPag9ntrRYL3GgC5uxuGGP
	ZeRC4aAz9e/66FMjXt2njaNcZpw9Qe27iWh/tzMW5XUQEqNLLxklDb62oLkSiVi6aoSM75gIpfq
	zdnOfvcCwEnzpBAoUCpYjoHq8nFr04SDnQ5TcmrLB8l9iDaKwylrb9/inxdHVn3j6lDERh7vwbS
	Rie9m3HiF+FaJzP2o2gcUwMxjyH1vKj7c+/tWQgoXyxI9mCmvgUar2SDhR9Os7qBjuayy7EfeNy
	KJlgHD7wCRK8BWXRisej4FCZkC3etZUdaniqlC4HaSUZLCYn97xWW68+5sO0Vx8nu2MgT6GxmTb
	wbgiUnpo4B9pZQ4uXNgX8Nn/ZEPlgU7UUCBLhi0JfYVU0CyGxfe5esY6IcmunRpjCL9lWOX7Gop
	s4uCKMoWDZ2lll/VMyDXhNp5zTNWVVCIikGkTiz+eJTpnZuv1AZ71QaoQlTdcA8P6w8Miu/Zso3
	rJ0BSpPNzv+9trDXlhSRk4jQfzbVkHatX82uEY1g6r3YwXRjGiMjhlJyrIGFn8SMfU+Sq8rD9pO
	YHDDyjOeOTsHlyd926t9bh2tTaqdwpk6YZQrgVMWU/4xTW0=
X-Received: by 2002:a17:902:e746:b0:2f7:395c:56f6 with SMTP id d9443c01a7336-2f772300127mr388458265ad.2.1798702484954;
        Wed, 30 Dec 2026 23:34:44 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm171869415ad.5.2026.12.30.23.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:34:44 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	David Howells <dhowells@redhat.com>,
	"David S . Miller" <davem@davemloft.net>
Cc: Stefan Berger <stefanb@linux.ibm.com>,
	linux-crypto@vger.kernel.org,
	keyrings@vger.kernel.org
Subject: [PATCH 2/2] pkcs7, public_key: Reject empty digests and unsupported X.509 sigs
Date: Thu, 31 Dec 2026 15:34:34 +0800
Message-ID: <20261231073434.3134071-3-wirsbf@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231073434.3134071-1-wirsbf@gmail.com>
References: <20261231073434.3134071-1-wirsbf@gmail.com>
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

When x509_get_sig_params() fails to allocate a signature hash algorithm
with -ENOENT, it sets cert->unsupported_sig = true and returns 0, leaving
cert->sig->m == NULL and cert->sig->m_size == 0.

Three gaps in PKCS#7 and asymmetric public-key verification allow such an
empty digest to reach the underlying signature verification algorithm:

1. In pkcs7_verify_sig_chain(), the x509->unsupported_sig check is placed
   inside if (x509->self_signed). Because x509_check_for_self_signed()
   skips setting cert->self_signed when cert->unsupported_sig is set,
   that check is unreachable, and non-self-signed certificates with an
   unsupported signature algorithm are not pruned.
2. In pkcs7_validate_trust_one(), last->unsupported_sig is not checked
   before invoking verify_signature() on last->sig against the trust
   keyring.
3. In public_key_verify_signature(), a NULL sig->m with non-zero
   sig->m_size is not rejected, and an empty digest is not rejected when
   !sig->algo_takes_data and a non-"none" hash algorithm is specified.

Fix all three sites:
- Prune any X.509 certificate with x509->unsupported_sig in
  pkcs7_verify_sig_chain() before checking x509->self_signed, preserving
  direct trust matching of certificates already in the trust keyring.
- Skip verifying last->sig against the trust keyring when
  last->unsupported_sig is set in pkcs7_validate_trust_one().
- Reject (!sig->m && sig->m_size) unconditionally, and reject
  (!sig->m || !sig->m_size) when !sig->algo_takes_data and sig->hash_algo
  is set to a hash other than "none", preserving empty-message
  verification for raw ML-DSA and unprefixed RSASSA-PKCS1-v1_5.

This issue was identified with AI-assisted code review and verified by
the author in a KVM guest using both keyctl(KEYCTL_PKEY_VERIFY) and
PKCS#7 module signature verification tests.

Fixes: 6c2dc5ae4ab7 ("X.509: Extract signature digest and make self-signed cert checks earlier")
Fixes: 00d60fd3b932 ("KEYS: Provide keyctls to drive the new key type ops for asymmetric keys [ver #2]")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 crypto/asymmetric_keys/pkcs7_trust.c  | 3 ++-
 crypto/asymmetric_keys/pkcs7_verify.c | 5 +++--
 crypto/asymmetric_keys/public_key.c   | 6 ++++++
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/crypto/asymmetric_keys/pkcs7_trust.c b/crypto/asymmetric_keys/pkcs7_trust.c
index 82ff3d2bb..fbb6221d6 100644
--- a/crypto/asymmetric_keys/pkcs7_trust.c
+++ b/crypto/asymmetric_keys/pkcs7_trust.c
@@ -83,7 +83,8 @@ static int pkcs7_validate_trust_one(struct pkcs7_message *pkcs7,
 	/* No match - see if the root certificate has a signer amongst the
 	 * trusted keys.
 	 */
-	if (last && (last->sig->auth_ids[0] || last->sig->auth_ids[1])) {
+	if (last && !last->unsupported_sig &&
+	    (last->sig->auth_ids[0] || last->sig->auth_ids[1])) {
 		key = find_asymmetric_key(trust_keyring,
 					  last->sig->auth_ids[0],
 					  last->sig->auth_ids[1],
diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric_keys/pkcs7_verify.c
index dc9b69478..ca9137a88 100644
--- a/crypto/asymmetric_keys/pkcs7_verify.c
+++ b/crypto/asymmetric_keys/pkcs7_verify.c
@@ -248,14 +248,15 @@ static int pkcs7_verify_sig_chain(struct pkcs7_message *pkcs7,
 			pr_debug("- authkeyid.skid %*phN\n",
 				 sig->auth_ids[1]->len, sig->auth_ids[1]->data);
 
+		if (x509->unsupported_sig)
+			goto unsupported_sig_in_x509;
+
 		if (x509->self_signed) {
 			/* If there's no authority certificate specified, then
 			 * the certificate must be self-signed and is the root
 			 * of the chain.  Likewise if the cert is its own
 			 * authority.
 			 */
-			if (x509->unsupported_sig)
-				goto unsupported_sig_in_x509;
 			x509->signer = x509;
 			pr_debug("- self-signed\n");
 			return 0;
diff --git a/crypto/asymmetric_keys/public_key.c b/crypto/asymmetric_keys/public_key.c
index d71747d93..635d2b356 100644
--- a/crypto/asymmetric_keys/public_key.c
+++ b/crypto/asymmetric_keys/public_key.c
@@ -390,6 +390,12 @@ int public_key_verify_signature(const struct public_key *pkey,
 	BUG_ON(!sig);
 	BUG_ON(!sig->s);
 
+	if ((!sig->m && sig->m_size) ||
+	    (!sig->algo_takes_data && sig->hash_algo &&
+	     strcmp(sig->hash_algo, "none") != 0 &&
+	     (!sig->m || !sig->m_size)))
+		return -EINVAL;
+
 	/*
 	 * If the signature specifies a public key algorithm, it *must* match
 	 * the key's actual public key algorithm.
-- 
2.98.0

