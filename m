Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072932;
	b=AOEmqlw/7B95TMRqWekpXXuKbc+bT6LSr6bgRyQM27zFmL5VijNKIUMftgAeXaoXvaik
	 YzQVFn3W9/RRiiJTcbrLQfRZoVsV5Ewt49aoxoL5/pG/mbMVgX4akkbbWWFw6fKjH0DD5
	 LmtY98U84WaupZoknKUsg1RAtReT786HFRInPSNUwsQJy4fHu2lSYAkvrNdes429DG69R
	 wdZaIYeHUNc+C7FGxzgqnj7rQg9b4QMxh0DvbArzOVcxnx6RF2z0k+P+lvA/t8CjkducU
	 04DfiOr/Qaq2kp8cUcnTiMs6vLXmMin2+YkzF7b6+xNHH+VRTZedfdNdAoGC/GLg6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072932;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Chr8SmRS7K6xTXmJjtgtNVCEaVj56SpmXiWAWOSs3o0=;
	b=L7F4V4QISpjW8bwktMPze6E1b2Lg7YYMmRS4xBhc1ifIdRIeeGbjEy1xGJ1b8K2LwqNL
	 0eSFEcQcTb0rgMsg/9v0HyQ3wp4uuff3JP14A9ipIzeLxdCICCC1ueby+KQzmvwpWVx9H
	 DIQ0RVnJYepm0CgLi53raoIfFL7K7DvqFTOXIMS01nneFFd0hNfF9iMwOKShnEGrgD9Xt
	 srwE3l3og8hoaTniHa4gWWOeAeTzp+DrQTaZ2KS5WgI7hBaL68krIhQtKBkDKiUeXKVdy
	 YIGpT1FUaHLmJxMzG7ZEglTMbEgtcGojxkg/jrrGGO6WqoVolUNJV8kYLCAFpOmtCpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T57jTLOz;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0265E606A329;
	Sat, 12 Dec 2026 10:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0265E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T57jTLOz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ch
	r8SmRS7K6xTXmJjtgtNVCEaVj56SpmXiWAWOSs3o0=; b=T57jTLOzdoSoUDHMMQ
	nvjAFKt/9UaIhVLzeYwU7UE1eS3w4n2u3ga57NOIsFI7HAF7MbNh/3WQZm90nClm
	k81v1jP0yIcHL+GoOrplS5Pbz3bSRzkO+WPkyzEeEx4/Bc3cSgjXrJ9QWJPAAxDM
	37yLcAaCvep9xBrHmZwLRyXLc=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3PzHkJx1rbKkoPQ--.7160S2;
	Sat, 12 Dec 2026 18:54:29 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: marvell/octeontx - check array bounds before writing in ucode_load_store()
Date: Sat, 12 Dec 2026 18:54:27 +0800
Message-ID: <20261212105427.82898-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3PzHkJx1rbKkoPQ--.7160S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWrWxJrW7Zr4xXr48Jw1kKrg_yoW5XF1fpa
	93AayjyF18XF90kryrCrW8Crn8Jws7tFWfGrZ7KFn2yrnrJw1xXrW2y3WIgFW7WrWkAw1a
	qay5Jry0qws8AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jNiSLUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9wUluGsdJ+WdGgAA3c

ucode_load_store() declares engs[] and ucode_filename[] on the stack
with OTX_CPT_MAX_ETYPES_PER_GRP (1) entry each. The "se:" and "ae:"
branches only check has_se/has_ae before writing engs[grp_idx], so an
input specifying both engine types writes past engs[] before the
post-loop check runs. Likewise, the filename branch checks
"ucode_idx > 1", allowing a second filename to write past
ucode_filename[].

Guard grp_idx and ucode_idx against OTX_CPT_MAX_ETYPES_PER_GRP before
indexing either stack array, and remove the now-unreachable post-loop
checks.

LLM assistance was used for code review.
Runtime testing was not performed due to lack of the required hardware.

Fixes: d9110b0b01ff ("crypto: marvell - add support for OCTEON TX CPT engine")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 .../crypto/marvell/octeontx/otx_cptpf_ucode.c    | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c b/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
index c66cd3229..89b7773c0 100644
--- a/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
+++ b/drivers/crypto/marvell/octeontx/otx_cptpf_ucode.c
@@ -1351,7 +1351,8 @@ static ssize_t ucode_load_store(struct device *dev,
 			if (strlen(val) != 4)
 				goto err_print;
 		} else if (!strncasecmp(val, "se", 2) && strchr(val, ':')) {
-			if (has_se || ucode_idx)
+			if (has_se || ucode_idx ||
+			    grp_idx >= OTX_CPT_MAX_ETYPES_PER_GRP)
 				goto err_print;
 			tmp = strim(strsep(&val, ":"));
 			if (!val)
@@ -1363,7 +1364,8 @@ static ssize_t ucode_load_store(struct device *dev,
 			engs[grp_idx++].type = OTX_CPT_SE_TYPES;
 			has_se = true;
 		} else if (!strncasecmp(val, "ae", 2) && strchr(val, ':')) {
-			if (has_ae || ucode_idx)
+			if (has_ae || ucode_idx ||
+			    grp_idx >= OTX_CPT_MAX_ETYPES_PER_GRP)
 				goto err_print;
 			tmp = strim(strsep(&val, ":"));
 			if (!val)
@@ -1375,7 +1377,7 @@ static ssize_t ucode_load_store(struct device *dev,
 			engs[grp_idx++].type = OTX_CPT_AE_TYPES;
 			has_ae = true;
 		} else {
-			if (ucode_idx > 1)
+			if (ucode_idx >= OTX_CPT_MAX_ETYPES_PER_GRP)
 				goto err_print;
 			if (!strlen(val))
 				goto err_print;
@@ -1390,14 +1392,6 @@ static ssize_t ucode_load_store(struct device *dev,
 		if (!(grp_idx && ucode_idx))
 			goto err_print;
 
-		if (ucode_idx > 1 && grp_idx < 2)
-			goto err_print;
-
-		if (grp_idx > OTX_CPT_MAX_ETYPES_PER_GRP) {
-			err_msg = "Error max 2 engine types can be attached";
-			goto err_print;
-		}
-
 	} else {
 		if (del_grp_idx < 0 ||
 		    del_grp_idx >= OTX_CPT_MAX_ENGINE_GROUPS) {

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

