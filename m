Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231810;
	b=eA1G4YK/JmC1JzATmlbwPAvMYZkoPHu+vS59oJHPZebWFHihVUjlyw+x+IeILgcZ0cct
	 insLy88Lg5mpNp3icPIVc5zsO+8P55nF0NTGUUMRalb6lTTXQS0iDuymAk3SAiHllWpZ8
	 mqE4jYxsH2ZbYQSWXaNNgsoy+usHQUk/28mCzTNg+2ALmj5/O89WhruQKjsUaRhv24iI+
	 nzT0uYJ6BP4lzYpiwQ2ZYpsD0TCaJI+3agKTjwZozICYA4mZqTQYjJHwHZ/uNtFvly1bo
	 Sd43Xa/kfaI2Gv3Hu+50zD8LERedHLNC358L4sSq+nK3l0Jwt1RwF2vUQGigTTVgm/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231810;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nh0N2C8tyh4SDHMFHA0sdxQwZy7Og2zbKfQmtHttpAE=;
	b=4l83Bv86/oQNP76M8rE/8ZjOCalKlAU2ShdXIKnlEZKEakpihG7Timlfo9NgD6CsJa8B
	 nyulLeubH4jZ/cRbhyIVVfTZoUvcjVFfoyv2HodNGFOVLgAv7uWa5GARnQO6D5Xr3WucD
	 6Bo0Y2iasRZpS3m/+5VL2x+0oN2XVgeVDjmU8N+Kdmrkl9Fih/RKdSM5ZO3liuXdP8k/y
	 fMeeHHNzfLsyx8Y5AAxV0VQM4+09y2kUJXIWyHZOfYHkYWBzj6EANuDNnfEpkrD6D7xFn
	 exYPUpTRuNRX0svq5xHQPcgkBdUNf4Kna03FeVxnaKWBZKJUjXKA2xy72CMUxr1ZBzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=TjfhebSb;
	arc=none smtp.remote-ip=51.250.60.164
Received: from forward104d.mail.yandex.net (forward104d.mail.yandex.net [51.250.60.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF08606A31D
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 07:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=TjfhebSb
Received: from mail-nwsmtp-smtp-production-main-63 (mail-nwsmtp-smtp-production-main-63.yp-c.yandex.net)
	by forward104d.mail.yandex.net (postfix) with ESMTPS id 6C207C04FD;
	Mon, 14 Dec 2026 10:03:19 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-63 with ESMTPSA id F3RvgI0X7W20-AqHj4iwh;
	Mon, 14 Dec 2026 10:03:18 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797231798; bh=nh0N2C8tyh4SDHMFHA0sdxQwZy7Og2zbKfQmtHttpAE=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=TjfhebSbDP8lt8ine5vt5s4w+odin4TKodrhRvS5BNrnZNSIipuIhe0sWEZ9DVKUk
	 dvYCNiPqEjoPkzmiWoktmS4xRkFnYjMzCF9pOj19ivivH0l53syYnGBJyfGgALhjmB
	 ph257M9Z4OVUxV/yFKaMutHRDqpySxWlwvzsCaf8=
Authentication-Results: mail-nwsmtp-smtp-production-main-63; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Thorsten Blum <blum@kernel.org>,
	linux-crypto@vger.kernel.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] crypto: octeontx - prefer mem_is_zero() over custom helper
Date: Mon, 14 Dec 2026 10:03:01 +0300
Message-ID: <20261214070301.1465373-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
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

Prefer the convenient mem_is_zero() over custom is_mem_zero() helper.

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c b/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
index c66cd322994f..544c6e8718cb 100644
--- a/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
+++ b/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
@@ -155,17 +155,6 @@ static int get_ucode_type(struct otx_cpt_ucode_hdr *ucode_hdr, int *ucode_type)
 	return 0;
 }
 
-static int is_mem_zero(const char *ptr, int size)
-{
-	int i;
-
-	for (i = 0; i < size; i++) {
-		if (ptr[i])
-			return 0;
-	}
-	return 1;
-}
-
 static int cpt_set_ucode_base(struct otx_cpt_eng_grp_info *eng_grp, void *obj)
 {
 	struct otx_cpt_device *cpt = (struct otx_cpt_device *) obj;
@@ -462,7 +451,7 @@ static struct tar_arch_info_t *load_tar_archive(struct device *dev,
 			goto release_tar_arch;
 		}
 
-		if (is_mem_zero(&tar_arch->fw->data[tar_offs],
+		if (mem_is_zero(&tar_arch->fw->data[tar_offs],
 		    2*TAR_BLOCK_LEN))
 			break;
 
-- 
2.56.1

